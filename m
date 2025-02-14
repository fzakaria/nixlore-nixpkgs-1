From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: init at 0.6.0-unstable-2025-02-27
Date: Fri, 14 Feb 2025 20:19:42 +0000
Message-ID: <380503.rc1956675950@nixpkgs.nixlore.dev>
In-Reply-To: <380503.patch.2b93bb147cef@nixpkgs.nixlore.dev>
References: <380503@nixpkgs.nixlore.dev> <380503.patch.2b93bb147cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380503#discussion_r1956675950
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +      read tag
> +      test "$tag" = "0" && tag="$version"; echo "$tag"
> +    '';
> +  };
> +
> +  meta = {
> +    description = "An embedded scheme interpreter in Rust";

```suggestion
    description = "Embedded scheme interpreter in Rust";
```
