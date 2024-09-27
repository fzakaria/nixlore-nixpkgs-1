From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd --user enable` links to `/nix/store/**` directly rather than to `/etc/systemd/user/*`
Date: Fri, 27 Sep 2024 22:00:13 +0000
Message-ID: <344371.c2380159974@nixpkgs.nixlore.dev>
In-Reply-To: <344371@nixpkgs.nixlore.dev>
References: <344371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344371#issuecomment-2380159974
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see.

Since you said I already enabled the service in the config, then what does `systemd.user.services.foo.enable` do?
