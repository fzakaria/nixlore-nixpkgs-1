From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: Late cleanup
Date: Sat, 28 Oct 2023 16:37:57 +0000
Message-ID: <261862.rc1375280348@nixpkgs.nixlore.dev>
In-Reply-To: <261862.rc1375267505@nixpkgs.nixlore.dev>
References: <261862@nixpkgs.nixlore.dev> <261862.rc1375267505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261862#discussion_r1375280348
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/syslog-ng/default.nix b/pkgs/tools/system/syslog-ng/default.nix
> @@ -100,7 +99,7 @@ stdenv.mkDerivation rec {
>      "--enable-dynamic-linking"
>      "--enable-systemd"
>      "--enable-smtp"
> -    "--with-python-packages=system"

It does install the python modules in `lib/syslog-ng/python` as far as I can tell.
