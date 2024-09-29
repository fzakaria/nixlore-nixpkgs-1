From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] healthchecks: 3.4 -> 3.6
Date: Sun, 29 Sep 2024 16:45:43 +0000
Message-ID: <345283.rc1780085075@nixpkgs.nixlore.dev>
In-Reply-To: <345283.patch.d179a5e5ba4e@nixpkgs.nixlore.dev>
References: <345283@nixpkgs.nixlore.dev> <345283.patch.d179a5e5ba4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345283#discussion_r1780085075
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -14,14 +14,14 @@ let
> [...]
>    format = "other";
>  
>    src = fetchFromGitHub {
>      owner = "healthchecks";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-hiuw7XfCDy+9fzuQMaeN9+XsENeBI1RNXy8IM1HIFhI=";
> +    sha256 = "sha256-aKt9L3ZgZ8HffcNNJaR+hAI38raWuLp2q/6+rvkl2pM=";

```suggestion
    hash = "sha256-aKt9L3ZgZ8HffcNNJaR+hAI38raWuLp2q/6+rvkl2pM=";
```
