From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Fri, 20 Jun 2025 08:55:17 +0000
Message-ID: <417221.rc2158395721@nixpkgs.nixlore.dev>
In-Reply-To: <417221.patch.724823fe237d@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev> <417221.patch.724823fe237d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#discussion_r2158395721
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -109,6 +109,6 @@ stdenv.mkDerivation rec {
>      license = licenses.mit;
>      homepage = "https://prosody.im";
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ toastal ];

It should be this line that needs to break into multiples since that’s just what `nixfmt` makes you do
