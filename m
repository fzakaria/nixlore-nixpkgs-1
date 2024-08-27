From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: use systemdLibs
Date: Tue, 27 Aug 2024 07:46:12 +0000
Message-ID: <337441.c2311801482@nixpkgs.nixlore.dev>
In-Reply-To: <337441@nixpkgs.nixlore.dev>
References: <337441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337441#issuecomment-2311801482
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Does this mean, that when I run postgresql via nix on a non-NixOS system I get fewer dependencies pulled in?

If by non-NixOS you mean Linux, then yes, because PostgreSQL won’t pull the entire `systemd` package for a single `sd_notify` function 😅

Darwin platforms don’t use systemd so it’s not an issue there.
