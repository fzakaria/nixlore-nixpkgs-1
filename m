From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Mon, 18 Mar 2024 19:45:46 +0000
Message-ID: <296950.rc1529168275@nixpkgs.nixlore.dev>
In-Reply-To: <296950.rc1528962858@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.rc1528962858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1529168275
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  installPhase = ''
> +    make install
> +  '';
> +
> +  meta = with lib; {
> +    description = "A bittorrent plugin for VLC.";
> +    homepage = "https://github.com/johang/vlc-bittorrent";
> +    license = licenses.gpl3;

Sorry, I am unsure how to tell. Is everything that uses GPLv3 - 29 June 2007 or later considered as `gpl3Plus`? Not very well-versed in legal terms.

That is, if it says GPL version 3, 29 June 2007 then it is `gpl3Plus`?
