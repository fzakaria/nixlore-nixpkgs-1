From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Applications missing darwin bundle on macOS (thus doesn't show up in Launchpad)
Date: Mon, 18 Nov 2024 09:59:45 +0000
Message-ID: <356913.c2482485969@nixpkgs.nixlore.dev>
In-Reply-To: <356913@nixpkgs.nixlore.dev>
References: <356913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356913#issuecomment-2482485969
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think Homebrew regularly creates bundles for apps that don’t have them, so for the purpose of attracting converts we should focus on correctly building and installing bundles for apps that support them upstream rather than spending engineering effort on creating our own or automating that process. Automatically‐generated bundles are generally of lower quality, anyway, not that they’re not nice to have.
