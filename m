From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Thu, 06 Jun 2024 12:52:20 +0000
Message-ID: <278982.rc1629483104@nixpkgs.nixlore.dev>
In-Reply-To: <278982.patch.526eb4b3f735@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.patch.526eb4b3f735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1629483104
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozilla-django-oidc/default.nix b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = isPy27;
> +
> +  src = fetchFromGitHub {
> +    owner = "mozilla";
> +    repo = "mozilla-django-oidc";
> +    rev = "${version}";

```suggestion
    rev = version;
```
