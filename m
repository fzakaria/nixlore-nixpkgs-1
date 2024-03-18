From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Mon, 18 Mar 2024 18:52:33 +0000
Message-ID: <296950.rc1529084528@nixpkgs.nixlore.dev>
In-Reply-To: <296950.rc1528964600@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.rc1528964600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1529084528
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    make install
> +  '';
> +
> +  meta = with lib; {
> +    description = "A bittorrent plugin for VLC.";
> +    homepage = "https://github.com/johang/vlc-bittorrent";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

> ### Does it work on Windows, Mac OS X, Android, Windows RT, iOS, my toaster?
> Probably. I have not tested. It should run since libtorrent works on most systems and the plugin is just standard C and C++. Patches are welcome.

[Quote from upstream](https://github.com/johang/vlc-bittorrent?tab=readme-ov-file#does-it-work-on-windows-mac-os-x-android-windows-rt-ios-my-toaster) does not specifically say it works on all platforms. It only *states* it works on Linux. So I assume it should be linux only?
