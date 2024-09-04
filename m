From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Wed, 04 Sep 2024 13:01:11 +0000
Message-ID: <339533.c2328968212@nixpkgs.nixlore.dev>
In-Reply-To: <339533@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#issuecomment-2328968212
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I haven't solved yet is the named pipes created in `/var/run/cato-sdp.*` are owned by root, they should probably be owned by a new `cato` group, so users don't need to run `cato-sdp` with root, or manually `chown` the pipes.
Suggestions welcome, nay, pleaded for.
