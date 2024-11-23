From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-upgrade: init at 1.22.2
Date: Sat, 23 Nov 2024 12:18:54 +0000
Message-ID: <358407.rc1855183889@nixpkgs.nixlore.dev>
In-Reply-To: <358407@nixpkgs.nixlore.dev>
References: <358407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358407#discussion_r1855183889
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-upgrade/default.nix b/pkgs/development/python-modules/django-upgrade/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "django-upgrade";
> +  version = "1.22.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "adamchainz";
> +    repo = pname;

```suggestion
    repo = "django-upgrade";
```
