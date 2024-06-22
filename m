From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sat, 22 Jun 2024 07:24:48 +0000
Message-ID: <315139.rc1649592119@nixpkgs.nixlore.dev>
In-Reply-To: <315139.rc1649588039@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.rc1649588039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1649592119
X-GitHub-Login: nicolas-goudry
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

That’s not the first time I see another reviewer say this. What is the rationale? At such a low level, it doesn’t introduce much hassle to understand the code. Would it be placed at a higher level I would agree with you, but I don’t understand why it would be an issue here.
