From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: 0.62.0 -> 0.65.0
Date: Thu, 28 Nov 2024 01:16:04 +0000
Message-ID: <358832.rc1861394181@nixpkgs.nixlore.dev>
In-Reply-To: <358832.patch.47e05fadce42@nixpkgs.nixlore.dev>
References: <358832@nixpkgs.nixlore.dev> <358832.patch.47e05fadce42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358832#discussion_r1861394181
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -150,8 +150,14 @@ let
> [...]
>  
> +    makeWrapperArgs = [
> +      "--set AIDER_CHECK_UPDATE false"
> +    ];
> +
>      preCheck = ''
>        export HOME=$(mktemp -d)
>        export AIDER_CHECK_UPDATE=false

I think it's safe to remove this line now
