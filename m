From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nolibc: init
Date: Mon, 28 Apr 2025 09:54:56 +0000
Message-ID: <402322.rc2063326385@nixpkgs.nixlore.dev>
In-Reply-To: <402322.patch.14e8d8782e84@nixpkgs.nixlore.dev>
References: <402322@nixpkgs.nixlore.dev> <402322.patch.14e8d8782e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402322#discussion_r2063326385
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nolibc/package.nix b/pkgs/by-name/no/nolibc/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  nolibcCheckPhase =
> +    ''
> +      echo "Doing a compilation test"
> +
> +      cat > hello-world.c <<END
> +      #include <stdio.h>
> +
> +      int main() { puts("Hello, world!"); }

Maybe we should return 0 explicitly, or does the nolibc as no mechanism to handle this?
