From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.review-heatmap: init at 1.0.1
Date: Mon, 23 Jun 2025 08:10:07 +0000
Message-ID: <419034.rc2160986893@nixpkgs.nixlore.dev>
In-Reply-To: <419034.patch.db98b9a00174@nixpkgs.nixlore.dev>
References: <419034@nixpkgs.nixlore.dev> <419034.patch.db98b9a00174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419034#discussion_r2160986893
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aab/package.nix b/pkgs/by-name/aa/aab/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "aab";
> +  version = "1.0.0-dev.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "glutanimate";
> +    repo = "anki-addon-builder";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
