From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Mon, 27 May 2024 17:13:33 +0000
Message-ID: <315139.rc1616277034@nixpkgs.nixlore.dev>
In-Reply-To: <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1616277034
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    categories = [
> +      "Audio"
> +      "Player"
> +    ];
> +  };
> +
> +  meta = with lib; {
> +    description = "A Jellyfin music client for mobile and desktop";

Just a suggestion, but since NixOS isn’t on mobile (afaik), I would keep the description concise and simple with something like « A Jellyfin music client ». Up to you!

If you change it, also change the `genericName` attribute of `makeDesktopItem`.
