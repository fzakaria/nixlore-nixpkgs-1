From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-version --json` is missing `configurationRevision`, `--configuration-revision` broken
Date: Fri, 03 May 2024 15:44:11 +0000
Message-ID: <303945.c2093270881@nixpkgs.nixlore.dev>
In-Reply-To: <303945@nixpkgs.nixlore.dev>
References: <303945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303945#issuecomment-2093270881
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is invalid, since the I had removed `system.configurationRevision` from my config by mistake.

I will open a PR with a test for this.
