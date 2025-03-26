From: "joyfulcat" <joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Wed, 26 Mar 2025 08:31:45 +0000
Message-ID: <388679.c2753589650@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#issuecomment-2753589650
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like version 6.5.6 has just been released, with RLBox quietly re-enabled. (Compare https://github.com/BrowserWorks/Waterfox/commits/6.5.6/.mozconfig-x86_64-pc-linux-gnu to https://github.com/BrowserWorks/Waterfox/commits/6.5.5/.mozconfig-x86_64-pc-linux-gnu. It seems they rewrote the entire commit history, sans the commit that disabled RLBox.)

No idea why the discrepancy between release notes, but It seems they've at least included a mention about it in their release docs:

> We temporarily disabled WASM sandboxed libraries for v6.5.5 due to build bustage in our release build pipeline. This has now been reverted due to fixing the underyling issues.

source: https://www.waterfox.net/docs/releases/6.5.6/
