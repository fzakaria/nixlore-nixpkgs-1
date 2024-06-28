From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Fri, 28 Jun 2024 12:52:32 +0000
Message-ID: <314440.c2196838587@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2196838587
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Drop `DynamicUser=` for the sake of clarity, since the same level of `systemd-analyze security` can be achieved without it. Note that therefore the state directory is no longer `/var/lib/private/radicle` but `/var/lib/radicle`.
