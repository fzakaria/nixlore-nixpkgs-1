From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: 2022-09-30 -> 2024-03-17
Date: Sat, 16 Mar 2024 05:20:46 +0000
Message-ID: <296255.rc1527097731@nixpkgs.nixlore.dev>
In-Reply-To: <296255.patch.88e6f980d99e@nixpkgs.nixlore.dev>
References: <296255@nixpkgs.nixlore.dev> <296255.patch.88e6f980d99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296255#discussion_r1527097731
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fzf-git-sh/default.nix b/pkgs/shells/fzf-git-sh/default.nix
> @@ -17,13 +17,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "junegunn";
>      repo = "fzf-git.sh";
> -    rev = "9190e1bf7273d85f435fa759a5c3b20e588e9f7e";
> -    sha256 = "sha256-2CGjk1oTXip+eAJMuOk/X3e2KTwfwzcKTcGToA2xPd4=";
> +    rev = "2b93e957684f7daca8b28cb74c9a7e7fc606e81e";
> +    sha256 = "sha256-0KFxwx6wGaHXIK0FrAVkodWDMjc9zQjEKbmNNMYm9dY=";

```suggestion
    hash = "sha256-0KFxwx6wGaHXIK0FrAVkodWDMjc9zQjEKbmNNMYm9dY=";
```
