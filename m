From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.typst: init at 0.12.2
Date: Tue, 14 Jan 2025 01:11:56 +0000
Message-ID: <373561.rc1913992753@nixpkgs.nixlore.dev>
In-Reply-To: <373561.patch.9f8a8df9c5aa@nixpkgs.nixlore.dev>
References: <373561@nixpkgs.nixlore.dev> <373561.patch.9f8a8df9c5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373561#discussion_r1913992753
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typst/default.nix b/pkgs/development/python-modules/typst/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "messense";
> +    repo = "typst-py";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
nit pick
