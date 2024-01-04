From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Thu, 04 Jan 2024 19:55:40 +0000
Message-ID: <277220.c1877679351@nixpkgs.nixlore.dev>
In-Reply-To: <277220@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#issuecomment-1877679351
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that latest force-push I removed `privateUsers = true` something I'm not super confident about.
my reasoning is that it was the only option that would cause the services permission errors to read from directorys within the base dir, such as log and config. even with `770` permissions applied.
I'd appreciate insight on the potential consequences of this if any as [this](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#PrivateUsers=) resource didn't help me understand much.

I also added more links to jellyfin documentation using some markdown after finding out that was available.
I'll have one more force push to cleanup a formatting mistake I left in from testing and then I'll move the PR out of a draft again.
