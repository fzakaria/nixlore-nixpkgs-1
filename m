From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 17.2.0 -> 17.9.1
Date: Sun, 23 Mar 2025 18:44:04 +0000
Message-ID: <392089.rc2009195736@nixpkgs.nixlore.dev>
In-Reply-To: <392089.patch.7dcaf4d07d41@nixpkgs.nixlore.dev>
References: <392089@nixpkgs.nixlore.dev> <392089.patch.7dcaf4d07d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392089#discussion_r2009195736
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -1,33 +1,33 @@
> [...]
> +    hash = "sha256-FGE/CVnf73u3w8Czb+NzS2qXf5OQPFI8ksTf0pKV7UY=";
>    };
>  
>    patches = [
> -    ./fix-shell-path.patch
> +    ./disable-kubernetes-test-on-darwin.patch
> +    ./disable-unix-socket-tests-on-darwin.patch
> +    ./disable-x509-certificate-check.patch

Usually a comment is added for each patch. Even if these filenames are quite explicit, it would be nice to know if these patch should be removed at the next bump.
