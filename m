From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Sat, 24 Feb 2024 02:45:36 +0000
Message-ID: <290280.rc1501324636@nixpkgs.nixlore.dev>
In-Reply-To: <290280.rc1501324350@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev> <290280.rc1501324350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#discussion_r1501324636
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbd/package.nix b/pkgs/by-name/sb/sbd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Netcat-clone, portable, offers strong encryption - features AES-128-CBC + HMAC-SHA1 encryption, program execution, choosing source port, continuous reconnection with delay and more";
> +    mainProgram = "sbd";
> +    homepage = "https://packetstormsecurity.com/UNIX/netcat/";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;

the home page should be `https://web.archive.org/web/20220626230420/http://www.tigerteam.se/dl/sbd/`
