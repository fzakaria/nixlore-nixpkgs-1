From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Tue, 05 Dec 2023 21:34:45 +0000
Message-ID: <267259.rc1416304837@nixpkgs.nixlore.dev>
In-Reply-To: <267259.rc1414660298@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev> <267259.rc1414660298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#discussion_r1416304837
X-GitHub-Login: WolfangAukang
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

Ready, applied to them all
