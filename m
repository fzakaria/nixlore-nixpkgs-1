From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamal-proxy: init at 0.9.1
Date: Wed, 25 Jun 2025 17:15:09 +0000
Message-ID: <415043.rc2167230916@nixpkgs.nixlore.dev>
In-Reply-To: <415043.patch.768e7f8d1683@nixpkgs.nixlore.dev>
References: <415043@nixpkgs.nixlore.dev> <415043.patch.768e7f8d1683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415043#discussion_r2167230916
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule rec {
> +  pname = "kamal-proxy";
> +  version = "0.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "basecamp";
> +    repo = "kamal-proxy";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
