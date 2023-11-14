From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added games/gnoll dice roller
Date: Tue, 14 Nov 2023 10:38:32 +0000
Message-ID: <266976.rc1392370544@nixpkgs.nixlore.dev>
In-Reply-To: <266976.r1729423992@nixpkgs.nixlore.dev>
References: <266976@nixpkgs.nixlore.dev> <266976.r1729423992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266976#discussion_r1392370544
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnoll/default.nix b/pkgs/games/gnoll/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [ python39 flex bison ];
> +
> +  installPhase = "mkdir -p $out/bin ; mv build/dice $out/bin";
> +
> +  meta = with lib; {
> +    homepage = "https://www.ianhunter.ie/GNOLL";
> +    description = "GNOLL is an efficient dice notation parser for multiple programming languages that supports a wide set of dice notation ";
> +    license = licenses.gpl3Plus;

In the upstream repository it says just GPL 3.0, so `licenses.gpl3Only` would be more accurate. (Or do you have other information?)
