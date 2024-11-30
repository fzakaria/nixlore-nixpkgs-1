From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntfy-sh: add secret file support
Date: Sat, 30 Nov 2024 04:34:53 +0000
Message-ID: <358260.rc1864080051@nixpkgs.nixlore.dev>
In-Reply-To: <358260.patch.bcba9bea2715@nixpkgs.nixlore.dev>
References: <358260@nixpkgs.nixlore.dev> <358260.patch.bcba9bea2715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358260#discussion_r1864080051
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -63,7 +94,6 @@ in
>        configuration = settingsFormat.generate "server.yml" cfg.settings;
>      in
>      lib.mkIf cfg.enable {
> -      # to configure access control via the cli

Isn't this a useful comment?
