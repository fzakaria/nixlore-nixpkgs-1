From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sat, 31 May 2025 18:24:32 +0000
Message-ID: <410846.rc2118148898@nixpkgs.nixlore.dev>
In-Reply-To: <410846.patch.0b95d24dabdd@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev> <410846.patch.0b95d24dabdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#discussion_r2118148898
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cflib/default.nix b/pkgs/development/python-modules/cflib/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    # Crazyflie (over USB)
> +    SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="5740", MODE="0664", GROUP="plugdev"
> +    EOF
> +  '';
> +
> +  meta = {
> +    description = "Python library for the Crazyflie quadcopter by Bitcraze";
> +    homepage = "https://github.com/bitcraze/crazyflie-lib-python";

```suggestion
    homepage = "https://github.com/bitcraze/crazyflie-lib-python";
    changelog = "https://github.com/bitcraze/crazyflie-lib-python/releases/tag/${version}";
```
