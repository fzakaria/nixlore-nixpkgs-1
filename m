From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nolibc: init
Date: Mon, 28 Apr 2025 10:11:24 +0000
Message-ID: <402322.rc2063352152@nixpkgs.nixlore.dev>
In-Reply-To: <402322.rc2063326385@nixpkgs.nixlore.dev>
References: <402322@nixpkgs.nixlore.dev> <402322.rc2063326385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402322#discussion_r2063352152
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

Oh wait in this sentence does it imply the return type being the one of `puts`?
