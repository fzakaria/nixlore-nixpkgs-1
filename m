From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Sun, 05 May 2024 21:47:27 +0000
Message-ID: <309099.c2094962038@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2094962038
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Could we make it so that this script runs when you change `services.k3s.enable` from `true` to `false`?

IMO that would be the most Nix-y way for this to work. Hopefully there's an appropriate systemd hook that can run when the k3s service is removed.

EDIT: a possible suggestion here: https://github.com/NixOS/nixpkgs/issues/98090#issuecomment-1980273467
