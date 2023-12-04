From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Mon, 04 Dec 2023 23:46:06 +0000
Message-ID: <267259.rc1414660298@nixpkgs.nixlore.dev>
In-Reply-To: <267259.patch.f4176dac0954@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev> <267259.patch.f4176dac0954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#discussion_r1414660298
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, python-gnupg
> +, requests
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage {
> +  pname = "proton-core";
> +  version = "unstable-2023-10-24"; #0.1.15

```suggestion
  version = "0.1.15-unstable-2023-10-24";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

Please apply such a fix to all packages.
