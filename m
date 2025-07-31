From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Thu, 31 Jul 2025 12:19:24 +0000
Message-ID: <417221.rc2245224855@nixpkgs.nixlore.dev>
In-Reply-To: <417221.rc2158395721@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev> <417221.rc2158395721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#discussion_r2245224855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -109,6 +109,6 @@ stdenv.mkDerivation rec {
>      license = licenses.mit;
>      homepage = "https://prosody.im";
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ toastal ];

Feel free to add the c3d2 team as well.
