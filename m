From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ollama: make `rocmOverrideGfx` backward compatible
Date: Wed, 24 Jul 2024 20:05:29 +0000
Message-ID: <329561.rc1690363625@nixpkgs.nixlore.dev>
In-Reply-To: <329561.rc1690097020@nixpkgs.nixlore.dev>
References: <329561@nixpkgs.nixlore.dev> <329561.rc1690097020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329561#discussion_r1690363625
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -147,3 +147,6 @@ ff5c8f6cc3d1f2e017e86d50965c14b71f00567b
>  
>  # pico-sdk: switch to finalAttrs (#329438)
>  8946018b0391ae594d167f1e58497b18de068968
> +
> +# nixos/ollama: format with nixfmt-rfc-style (#329561)
> +70e758fd18cb03009fb3be691428a92e01dd5f68

Are you sure? The impression I got from #329353 (when I first saw `.git-blame-ignore-revs`) was that it was there to keep more useful information available in git blame, preventing it from being lost by large, syntactically equivalent changes that touch most of the file.

It seemed to me to be perfectly applicable to reformatting with a new formatter, since about 80% of the file has been changed. Is my evaluation incorrect? Is there a reason why I shouldn't change `.git-blame-ignore-revs`?
