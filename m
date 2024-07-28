From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: fix 32bit driver check, use 32bit compatible ldd, make pressure-vessel better
Date: Sun, 28 Jul 2024 19:47:09 +0000
Message-ID: <330468.rc1694313207@nixpkgs.nixlore.dev>
In-Reply-To: <330468.patch.52cf1248c128@nixpkgs.nixlore.dev>
References: <330468@nixpkgs.nixlore.dev> <330468.patch.52cf1248c128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330468#discussion_r1694313207
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -153,3 +153,6 @@ bdfde18037f8d9f9b641a4016c8ada4dc4cbf856
>  
>  # nixos/ollama: format with nixfmt-rfc-style (#329561)
>  246d1ee533810ac1946d863bbd9de9b525818d56
> +
> +# steam: cleanup (#216972)
> +ad815aebfbfe1415ff6436521d545029c803c3fb

Isn't necessary anymore, is it?
