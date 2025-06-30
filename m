From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enry: init at 1.3.0
Date: Mon, 30 Jun 2025 22:59:47 +0000
Message-ID: <421357.rc2176114172@nixpkgs.nixlore.dev>
In-Reply-To: <421357.patch.5b2aee74c200@nixpkgs.nixlore.dev>
References: <421357@nixpkgs.nixlore.dev> <421357.patch.5b2aee74c200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421357#discussion_r2176114172
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enry/package.nix b/pkgs/by-name/en/enry/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildGoModule rec {
> +  pname = "enry";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "go-enry";
> +    repo = "enry";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
