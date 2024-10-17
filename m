From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] await: 1.0.2 -> 1.0.5
Date: Thu, 17 Oct 2024 19:39:15 +0000
Message-ID: <349294.rc1805322967@nixpkgs.nixlore.dev>
In-Reply-To: <349294.rc1805297457@nixpkgs.nixlore.dev>
References: <349294@nixpkgs.nixlore.dev> <349294.rc1805297457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349294#discussion_r1805322967
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/await/package.nix b/pkgs/by-name/aw/await/package.nix
> @@ -30,11 +32,18 @@ stdenv.mkDerivation rec {
>      install -Dm755 await -t $out/bin
>      install -Dm444 LICENSE -t $out/share/licenses/await
>      install -Dm444 README.md -t $out/share/doc/await
> -    installShellCompletion --cmd await autocomplete.{bash,fish,zsh}
> +    installShellCompletion --cmd await \
> +      --bash autocompletions/await.bash \
> +      --fish autocompletions/await.fish \
> +      --zsh autocompletions/await.zsh

Done
