From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Wed, 22 Jan 2025 20:46:01 +0000
Message-ID: <366359.c2608228712@nixpkgs.nixlore.dev>
In-Reply-To: <366359@nixpkgs.nixlore.dev>
References: <366359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366359#issuecomment-2608228712
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using unstable and the 01-21 version should have the change to skip the tests right? Or do I need to force it onto a different version?

Yes that's the latest nixos-unstable revision, which contains #371743



> edit: It looks like the skipped tests don't line up with the ones that are failing for me on darwin, which are mostly the same as the original report.

It's definitely possible that darwin has _different_ issues to linux.
