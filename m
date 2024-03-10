From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix hard-coded `sourceRoot` prefix for `fetchgit`-based `src`
Date: Sun, 10 Mar 2024 19:59:35 +0000
Message-ID: <294334.c1987345859@nixpkgs.nixlore.dev>
In-Reply-To: <294334@nixpkgs.nixlore.dev>
References: <294334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294334#issuecomment-1987345859
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to stay on the safe side, could you please call `@ofborg build` with all the derivations that were updated?

Is there a way to programmatically get the list of packages? The `nixpkgs-review` output goes too large to copy and paste from the terminal.

If not, I'll just log the output of nixpkgs-review and select them out manually.
