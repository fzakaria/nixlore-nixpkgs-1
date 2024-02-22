From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neocities-cli: init at 0.0.18
Date: Thu, 22 Feb 2024 09:45:21 +0000
Message-ID: <290514.rc1498957930@nixpkgs.nixlore.dev>
In-Reply-To: <290514.patch.c22626adf93a@nixpkgs.nixlore.dev>
References: <290514@nixpkgs.nixlore.dev> <290514.patch.c22626adf93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290514#discussion_r1498957930
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities-cli/Gemfile.lock b/pkgs/by-name/ne/neocities-cli/Gemfile.lock
> @@ -0,0 +1,48 @@
> [...]
> +      tty-screen (~> 0.6.4)
> +    unicode-display_width (1.8.0)
> +    unicode_utils (1.4.0)
> +    wisper (1.6.1)
> +
> +PLATFORMS
> +  ruby
> +  x86_64-linux

bundix doesn't deal well with platform gems,  maybe it's ok in this case. Is there an upstream Gemfile.lock ?
