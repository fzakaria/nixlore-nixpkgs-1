From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: Late cleanup
Date: Sat, 28 Oct 2023 15:00:29 +0000
Message-ID: <261862.rc1375267505@nixpkgs.nixlore.dev>
In-Reply-To: <261862.patch.1916a0cb9e97@nixpkgs.nixlore.dev>
References: <261862@nixpkgs.nixlore.dev> <261862.patch.1916a0cb9e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261862#discussion_r1375267505
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/syslog-ng/default.nix b/pkgs/tools/system/syslog-ng/default.nix
> @@ -100,7 +99,7 @@ stdenv.mkDerivation rec {
>      "--enable-dynamic-linking"
>      "--enable-systemd"
>      "--enable-smtp"
> -    "--with-python-packages=system"

I'm curious about the difference this makes: it seems to have the same consequences in https://github.com/syslog-ng/syslog-ng/blob/449f16278a61ff83e069190b4850002d7c7c68d7/configure.ac#L1740-L1749
