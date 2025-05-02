From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] redis: 7.2.7 -> 7.4.2
Date: Fri, 02 May 2025 10:35:44 +0000
Message-ID: <399462.c2846897662@nixpkgs.nixlore.dev>
In-Reply-To: <399462@nixpkgs.nixlore.dev>
References: <399462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399462#issuecomment-2846897662
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, that took a turn. I guess they saw the userbase leaking out...

In [the agplv3 PR](https://github.com/redis/redis/pull/13997), "your choice of [RSAL/SSPL/AGPLv3]" is constantly mentioned. However, in [licenses.nix](https://github.com/NixOS/nixpkgs/blob/00afadaba4cf0842c41997cabe75e3b04e232657/lib/licenses.nix#L1201-L1209) it is said that SSPL is just an unfree variant of AGPL. So I think it's fine to just call it AGPLv3, since it's an OR relation with the other licenses. They do however still have a CLA: https://cla-assistant.io/redis/redis so that should probably be kept in mind.

We cannot do that yet though, as apparently [8.0 isn't out yet](https://github.com/redis/redis/issues/14000).
