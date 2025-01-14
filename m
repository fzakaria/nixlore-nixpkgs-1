From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: fix cross compilation
Date: Tue, 14 Jan 2025 23:18:07 +0000
Message-ID: <373662.c2591301020@nixpkgs.nixlore.dev>
In-Reply-To: <373662@nixpkgs.nixlore.dev>
References: <373662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373662#issuecomment-2591301020
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would think those Exec= lines should point to the binary. Maybe a gnome maintainer can check whether it is okay as is or not.

i would think so too. the `Exec=/app/libexec/localsearch-3` lines you show exist today on master, for native builds. so gonna undraft this PR & say that's a separate issue to look into.
