From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "electron_25: eol"
Date: Thu, 07 Dec 2023 12:41:53 +0000
Message-ID: <272658.c1845275843@nixpkgs.nixlore.dev>
In-Reply-To: <272658@nixpkgs.nixlore.dev>
References: <272658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272658#issuecomment-1845275843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides that, it should be a motivation to interact with bitwarden upstream to get their electron dependency updated.

The Electron 26 update was reverted because it caused an issue https://github.com/bitwarden/clients/issues/6560

I've asked if there is some progress we can follow https://github.com/bitwarden/clients/pull/6573#issuecomment-1845271282



> We can not build 6+ chromium derivations for each staging cycle, especially on aarch64-linux this will kill hydra and even worse backfire into not being able to have Electron built from source at all.

but since then we removed the chromium dev/beta variants. Can't hydra hold this extra package for a month longer? Having to rely on binary packages because of that is not a resolution I want to accept.
