From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tola: init at 0.4.1
Date: Fri, 08 Aug 2025 22:43:10 +0000
Message-ID: <418162.rc2264092567@nixpkgs.nixlore.dev>
In-Reply-To: <418162.patch.dd35f74ce8ad@nixpkgs.nixlore.dev>
References: <418162@nixpkgs.nixlore.dev> <418162.patch.dd35f74ce8ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418162#discussion_r2264092567
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-bDQHdBxj4rarNnZDmPsClDaOqrdMCzM5usWX+9raYOU=";
> +
> +  # There are not any tests in source project.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A static site generator for typst-based blog, written in Rust";

```suggestion
    description = "Static site generator for typst-based blog, written in Rust";
```
Not start with the definite or an indefinite article.
