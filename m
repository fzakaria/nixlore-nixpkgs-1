From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuinfo: disable tests
Date: Sat, 08 Feb 2025 22:50:32 +0000
Message-ID: <380285.c2645972313@nixpkgs.nixlore.dev>
In-Reply-To: <380285@nixpkgs.nixlore.dev>
References: <380285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380285#issuecomment-2645972313
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cpuinfo` is currently broken on darwin ([logs](https://paste.glepage.com/raw/duck)).
I would be in favor of merging this right now as a quick fix.

Of course, we should then open a follow-up issue/PR.
