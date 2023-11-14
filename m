From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added games/gnoll dice roller
Date: Tue, 14 Nov 2023 11:01:35 +0000
Message-ID: <266976.rc1392409342@nixpkgs.nixlore.dev>
In-Reply-To: <266976@nixpkgs.nixlore.dev>
References: <266976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266976#discussion_r1392409342
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnoll/default.nix b/pkgs/games/gnoll/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  installPhase = "mkdir -p $out/bin ; mv build/dice $out/bin";
> +
> +  meta = with lib; {
> +    homepage = "https://www.ianhunter.ie/GNOLL";
> +    description = "GNOLL is an efficient dice notation parser for multiple programming languages that supports a wide set of dice notation ";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ 0x4d6165 ];

Don't forget to add yourself, in the same pull request but as a separate commit, to `maintainers/maintainer-list.nix` :-)
