From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Fri, 08 Aug 2025 22:35:25 +0000
Message-ID: <419494.rc2264086304@nixpkgs.nixlore.dev>
In-Reply-To: <419494.patch.cac72d4feb39@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.patch.cac72d4feb39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2264086304
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsym/package.nix b/pkgs/by-name/ds/dsym/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "dsym";
> +  version = "1.0.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "nerdbude";
> +    repo = "dsym";
> +    rev = version;

```suggestion
    tag = version;
```
use tag for a tag
