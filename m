From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.9.5 -> 4.9.6
Date: Wed, 23 Apr 2025 15:15:16 +0000
Message-ID: <400949.rc2056292207@nixpkgs.nixlore.dev>
In-Reply-To: <400949.patch.30dd3cef6aea@nixpkgs.nixlore.dev>
References: <400949@nixpkgs.nixlore.dev> <400949.patch.30dd3cef6aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400949#discussion_r2056292207
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-network-manager/default.nix b/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
> @@ -77,7 +77,6 @@ buildPythonPackage rec {
>    '';
>  
>    meta = {
> -    broken = true; # ModuleNotFoundError: No module named 'proton.vpn.local_agent'

```nix
# https://github.com/NixOS/nixpkgs/issues/401088
# ModuleNotFoundError: No module named 'proton.vpn.local_agent'
broken = pythonAtLeast "3.13";
```
