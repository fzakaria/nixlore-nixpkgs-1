From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:59:18 +0000
Message-ID: <355563.rc1848730779@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.13430037575c@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.13430037575c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848730779
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zilliandomizer/default.nix b/pkgs/development/python-modules/zilliandomizer/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "zilliandomizer";
> +  version = "0.9.0";
> +  pyproject = true;
> +

```suggestion

  disabled = pythonOlder "3.8";

```
Nit
