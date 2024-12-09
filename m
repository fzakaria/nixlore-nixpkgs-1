From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chatterino7: init at 7.5.1
Date: Mon, 09 Dec 2024 22:35:03 +0000
Message-ID: <345298.rc1876857887@nixpkgs.nixlore.dev>
In-Reply-To: <345298.rc1876352514@nixpkgs.nixlore.dev>
References: <345298@nixpkgs.nixlore.dev> <345298.rc1876352514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345298#discussion_r1876857887
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,49 +1,130 @@
> [...]
> +          ''
> +            Chatterino is a chat client for Twitch chat.
> +            It aims to be an improved/extended version of the Twitch web chat.
> +            Chatterino 2 is the second installment of the Twitch chat client series "Chatterino".
> +          ''
> +          + extraDescription;
> +        homepage = "https://github.com/${src.owner}/${src.repo}";
> +        changelog = "https://github.com/${src.owner}/${src.repo}/blob/${src.rev}/CHANGELOG.md";

I was not aware, but I agree it would probably make sense for the homepage to be clickable, however what influenced me to do this was that changelog in most cases contain the version in some way or another. 

This implementation was a less verbose way to provide accurate changelog/homepage links. 
I will move this up a level as you suggested to at least make the homepage clickable, however the changelog would still be having `${src.rev}` to remain accurate.
