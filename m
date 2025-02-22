From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide/nixos: use config.security.wrapperDir
Date: Sat, 22 Feb 2025 16:49:21 +0000
Message-ID: <384290.c2676300908@nixpkgs.nixlore.dev>
In-Reply-To: <384290@nixpkgs.nixlore.dev>
References: <384290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384290#issuecomment-2676300908
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snif test made with `nix eval .#nixosTests --apply builtins.attrNames --json | jq '.[]' -r | grep -F "$(git ls-files --modified  | sd '^([a-z]*/){3}(.*)\.nix$' '$2' | tr / '\n' | sort -u)"`:

@ofborg test agorakit cinnamon-wayland containers-restart_networking dovecot 
@ofborg test firejail gitlab gns3-server healthchecks 
@ofborg test incron incus incus-lts librenms 
@ofborg test magic-wormhole-mailbox-server mailcatcher mailhog mailman 
@ofborg test mailpit mastodon mate-wayland mediawiki 
@ofborg test misc monica netdata networking 
@ofborg test networkingProxy nextcloud nix-misc pantheon-wayland 
@ofborg test pixelfed pretalx pretix rss2email 
@ofborg test samba samba-wsdd smokeping snipe-it 
@ofborg test sogo stalwart-mail systemd-misc xfce-wayland
