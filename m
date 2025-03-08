From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs-flake: pass full flake to registry if possible
Date: Sat, 08 Mar 2025 05:20:52 +0000
Message-ID: <388090.c2708034607@nixpkgs.nixlore.dev>
In-Reply-To: <388090@nixpkgs.nixlore.dev>
References: <388090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388090#issuecomment-2708034607
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, hmmm. Okay yeah. Probably is fine, though i have some questions about whether that last modified timestamp is consistently well behaved in all instances. or the rev for that matter (due to the dirty vs not thing).

Re the bug mentioned, it's not that bug because that one is about doing it to things not named source. They regressed even *more* stuff, including paths that *are* named `source`.
