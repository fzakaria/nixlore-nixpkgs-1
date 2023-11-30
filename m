From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added games/gnoll dice roller
Date: Thu, 30 Nov 2023 20:24:54 +0000
Message-ID: <266976.rc1411222532@nixpkgs.nixlore.dev>
In-Reply-To: <266976.r1758382834@nixpkgs.nixlore.dev>
References: <266976@nixpkgs.nixlore.dev> <266976.r1758382834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266976#discussion_r1411222532
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnoll/default.nix b/pkgs/games/gnoll/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  installPhase = "mkdir -p $out/bin ; mv build/dice $out/bin";
> +
> +  meta = with lib; {
> +    homepage = "https://www.ianhunter.ie/GNOLL";
> +    description = "an efficient dice notation parser for multiple programming languages that supports a wide set of dice notation";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ _0x4d6165 ];
> +  };

Set platforms
