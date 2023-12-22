From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tmux-sessionizer: 0.2.3 -> 0.3.0
Date: Fri, 22 Dec 2023 15:00:33 +0000
Message-ID: <276032.rc1435140621@nixpkgs.nixlore.dev>
In-Reply-To: <276032.patch.fea79f43d336@nixpkgs.nixlore.dev>
References: <276032@nixpkgs.nixlore.dev> <276032.patch.fea79f43d336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276032#discussion_r1435140621
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -5,20 +5,32 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "jrmoulton";
> -    repo = pname;
> +    repo = name;
>      rev = "v${version}";
> -    sha256 = "sha256-TTt4pEWlt1cL9SBM6C5dX88MqhBqr4Qt8INnWny8WL4=";
> +    sha256 = "sha256-ZascTDIV9MqPPtK0CHSXUW5gIk/zjRhUB0xATcu7ICM=";

```suggestion
    hash = "sha256-ZascTDIV9MqPPtK0CHSXUW5gIk/zjRhUB0xATcu7ICM=";
```
