From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/foot: misc usability improvements of module
Date: Sun, 01 Sep 2024 10:42:55 +0000
Message-ID: <338636.rc1740059194@nixpkgs.nixlore.dev>
In-Reply-To: <338636.rc1739754593@nixpkgs.nixlore.dev>
References: <338636@nixpkgs.nixlore.dev> <338636.rc1739754593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338636#discussion_r1740059194
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/manpage-urls.json b/doc/manpage-urls.json
> @@ -146,6 +146,9 @@
>    "bootup(7)": "https://www.freedesktop.org/software/systemd/man/bootup.html",
>    "daemon(7)": "https://www.freedesktop.org/software/systemd/man/daemon.html",
>    "file-hierarchy(7)": "https://www.freedesktop.org/software/systemd/man/file-hierarchy.html",
> +  "foot.ini(1)": "https://man.archlinux.org/man/foot.1.en",
> +  "footclient(1)": "https://man.archlinux.org/man/footclient.1.en",

Doesn't really hurt and probably makes updating the module docs less hazardous.
