From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmReview: 2.12.0 -> 2.13.1
Date: Sat, 15 Feb 2025 13:10:12 +0000
Message-ID: <382294.rc1957115386@nixpkgs.nixlore.dev>
In-Reply-To: <382294.patch.23fed8e6f5be@nixpkgs.nixlore.dev>
References: <382294@nixpkgs.nixlore.dev> <382294.patch.23fed8e6f5be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382294#discussion_r1957115386
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-review/default.nix b/pkgs/development/compilers/elm/packages/elm-review/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    changelog = "https://github.com/jfmengels/node-elm-review/blob/v${src.rev}/CHANGELOG.md";
> +    description = "Analyzes Elm projects, to help find mistakes before your users find them";
> +    mainProgram = "elm-review";
> +    homepage = "https://github.com/jfmengels/node-elm-review";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [
> +      turbomack
> +      zupo

good to see more maintainers there :+1:
