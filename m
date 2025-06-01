From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sun, 01 Jun 2025 08:26:15 +0000
Message-ID: <410846.rc2118878374@nixpkgs.nixlore.dev>
In-Reply-To: <410846.patch.0b95d24dabdd@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev> <410846.patch.0b95d24dabdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#discussion_r2118878374
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cflib/default.nix b/pkgs/development/python-modules/cflib/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    packaging
> +    libusb-package
> +    pyserial
> +  ];
> +
> +  disabledTestPaths = [
> +    "sys_test/single_cf_grounded/" # exception: Cannot find a Crazyradio Dongle (HW required)
> +    "sys_test/swarm_test_rig/" # exception: Cannot find a Crazyradio Dongle (HW required)

```suggestion
    # exception: Cannot find a Crazyradio Dongle (HW required)
    "sys_test/single_cf_grounded/"
    "sys_test/swarm_test_rig/"
```
nit.
