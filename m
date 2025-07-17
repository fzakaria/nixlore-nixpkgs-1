From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript: minimize package-lock.json
Date: Thu, 17 Jul 2025 12:48:11 +0000
Message-ID: <414404.c3083946310@nixpkgs.nixlore.dev>
In-Reply-To: <414404@nixpkgs.nixlore.dev>
References: <414404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414404#issuecomment-3083946310
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How should I move forward with this?
My understanding is that #411350 received considerable negative feedback https://github.com/NixOS/nixpkgs/pull/411350#discussion_r2129288326 regarding its update approach. I'd prefer not to wait until the next TypeScript release in this state.

I'm not committed to any specific methodology, whether it's keeping this PR, reverting #411350, or maintaining the current status (to keep #411350). However, I'd like to get a clear direction so we can close out any pending PRs.
Also, it seems the TypeScript repository plans to release version 5.9 around 2025-07-22.
