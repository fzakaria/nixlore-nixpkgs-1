From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Mon, 11 Nov 2024 00:59:37 +0000
Message-ID: <354396.rc1835840850@nixpkgs.nixlore.dev>
In-Reply-To: <354396.patch.1628b4a4e654@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev> <354396.patch.1628b4a4e654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#discussion_r1835840850
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffmpeg-livepeer/package.nix b/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +in
> +
> +(ffmpeg_7-full.override {
> +  inherit version;
> +  source = fetchFromGitHub {
> +    owner = "livepeer";
> +    repo = "FFmpeg";
> +    rev = "d9751c73e714b01b363483db358b1ea8022c9bea";

Please explain where this comes from. If upstream doesn't tag releases and this is just the latest master, just write that.

What I'm concerned with here is that future you and other maintainers know they should update this.
