From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: chroot into mastodon home directory to prevent error
Date: Wed, 30 Apr 2025 16:08:10 +0000
Message-ID: <392447.c2842502763@nixpkgs.nixlore.dev>
In-Reply-To: <392447@nixpkgs.nixlore.dev>
References: <392447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392447#issuecomment-2842502763
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you change your sudo config?

The default settings are used.



> sudo -u mastodon -s /bin/sh -c 'mastodon-tootctl'

I'm getting an error with this variant:
```
/nix/store/sdnyiyrwpqdc9vlc60rpi9927brhmxbn-bundler-2.6.6/lib/ruby/gems/3.3.0/gems/bundler-2.6.6/lib/bundler/shared_helpers.rb:54:in `chdir': Permission denied @ dir_chdir0 - /home/user (Errno::EACCES)
```
