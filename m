From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Duplicate icon in plasma with URL Handler tag if .local/share/plasma-systemmonitor/overview.page exists.
Date: Fri, 21 Mar 2025 17:51:46 +0000
Message-ID: <391341.c2744061345@nixpkgs.nixlore.dev>
In-Reply-To: <391341@nixpkgs.nixlore.dev>
References: <391341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391341#issuecomment-2744061345
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to kinda repro this on nixos-unstable, I'm not sure the repro steps are pointing at the root of the problem.

Before I tested anything, I hadn't pinned code, and `.local/share/plasma-systemmonitor/overview.page` already existed.

I pinned code, it worked as expected despite the file existing.

I rebooted, `.local/share/plasma-systemmonitor/overview.page` still existed, vscode stopped grouping with the pinned icon.
