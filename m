From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sat, 22 Jun 2024 10:01:43 +0000
Message-ID: <315139.rc1649622454@nixpkgs.nixlore.dev>
In-Reply-To: <315139.rc1649588039@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.rc1649588039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1649622454
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      "AudioVideo"
> +      "Audio"
> +      "Player"
> +      "Music"
> +    ];
> +  };
> +
> +  meta = with lib; {

I changed it to match the manual at https://nixos.org/manual/nixpkgs/unstable/#chap-meta
