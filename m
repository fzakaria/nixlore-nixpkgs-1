From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Wed, 30 Oct 2024 14:00:12 +0000
Message-ID: <349198.rc1822705135@nixpkgs.nixlore.dev>
In-Reply-To: <349198.patch.258dd6eaa66c@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev> <349198.patch.258dd6eaa66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#discussion_r1822705135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm644 src/intel_lpmd_dbus_interface.xml $out/share/dbus-1/interfaces/org.freedesktop.intel_lpmd.xml
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/intel/intel-lpmd";
> +    description = "Linux daemon used to optimize active idle power.";

```suggestion
    description = "Linux daemon used to optimize active idle power";
```
