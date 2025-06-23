From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httplz: 1.13.2 -> 2.5.0
Date: Mon, 23 Jun 2025 16:32:23 +0000
Message-ID: <418861.rc2162024653@nixpkgs.nixlore.dev>
In-Reply-To: <418861.patch.ab365925cd1d@nixpkgs.nixlore.dev>
References: <418861@nixpkgs.nixlore.dev> <418861.patch.ab365925cd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418861#discussion_r2162024653
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httplz/package.nix b/pkgs/by-name/ht/httplz/package.nix
> @@ -1,26 +1,32 @@
> [...]
> -  src = fetchCrate {
> -    inherit version;
> -    pname = "https";
> -    hash = "sha256-uxEMgSrcxMZD/3GQuH9S/oYtMUPzgMR61ZzLcb65zXU=";
> +  src = fetchFromGitHub {
> +    owner = "thecoshman";
> +    repo = "http";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
