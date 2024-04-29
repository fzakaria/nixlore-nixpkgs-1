From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hieroglyphic: init at 1.0.1
Date: Mon, 29 Apr 2024 23:31:41 +0000
Message-ID: <307857.rc1583906156@nixpkgs.nixlore.dev>
In-Reply-To: <307857.patch.defd2784227f@nixpkgs.nixlore.dev>
References: <307857@nixpkgs.nixlore.dev> <307857.patch.defd2784227f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307857#discussion_r1583906156
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hieroglyphic/package.nix b/pkgs/by-name/hi/hieroglyphic/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "hieroglyphic";
> +  version = "1.0.1";
> +  # Note: 1.1.0 requires a higher gtk4 version. This requirement could be patched out.
> +
> +  src = fetchFromGitHub {
> +    owner = "FineFindus";
> +    repo = "Hieroglyphic";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
