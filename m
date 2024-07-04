From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ryd-client: init at 0.0.6
Date: Thu, 04 Jul 2024 04:47:25 +0000
Message-ID: <322094.rc1665112731@nixpkgs.nixlore.dev>
In-Reply-To: <322094.patch.a0eaad753169@nixpkgs.nixlore.dev>
References: <322094@nixpkgs.nixlore.dev> <322094.patch.a0eaad753169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322094#discussion_r1665112731
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ryd-client/default.nix b/pkgs/development/python-modules/ryd-client/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  build-system = [ setuptools ];
> +  dependencies = [ requests ];
> +
> +  meta = {
> +    description = "Python client library for the Return YouTube Dislike API ";
> +    homepage = "https://github.com/bbilly1/ryd-client";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

```suggestion
```
