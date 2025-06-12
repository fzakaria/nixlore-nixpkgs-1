From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-search: init at 0.7.2
Date: Thu, 12 Jun 2025 15:38:46 +0000
Message-ID: <416090.rc2143089566@nixpkgs.nixlore.dev>
In-Reply-To: <416090.patch.4d7602b96302@nixpkgs.nixlore.dev>
References: <416090@nixpkgs.nixlore.dev> <416090.patch.4d7602b96302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416090#discussion_r2143089566
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s-/s-search/package.nix b/pkgs/by-name/s-/s-search/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "s-search";
> +  version = "0.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "zquestz";
> +    repo = "s";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
