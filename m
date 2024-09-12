From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alioth: init at 0.5.0
Date: Thu, 12 Sep 2024 17:00:26 +0000
Message-ID: <339782.rc1757255778@nixpkgs.nixlore.dev>
In-Reply-To: <339782.rc1745918261@nixpkgs.nixlore.dev>
References: <339782@nixpkgs.nixlore.dev> <339782.rc1745918261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339782#discussion_r1757255778
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alioth/package.nix b/pkgs/by-name/al/alioth/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  cargoHash = "sha256-J+1SXHQJJxT0qN/ELAvwQFnKCo13ZrQClpbfleM4PkA=";
> +
> +  separateDebugInfo = true;
> +
> +  checkFlags = [
> +    # Failing test case
> +    "--skip" "test_align_up_panic"

Right, but why not?  What's the reason we don't care about this test passing, but we do care about all the others?
