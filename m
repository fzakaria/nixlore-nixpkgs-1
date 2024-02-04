From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsignal-ffi: 0.36.1 -> 0.39.2, mautrix-signal: unstable-2023-12-30 -> unstable-2024-01-30
Date: Sun, 04 Feb 2024 21:38:11 +0000
Message-ID: <285374.c1925926691@nixpkgs.nixlore.dev>
In-Reply-To: <285374@nixpkgs.nixlore.dev>
References: <285374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285374#issuecomment-1925926691
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it can be expected, since it's pre-release (the Go version of the bridge). If you want to have the pre-release in nixpkgs is not a question to ask since it's already there. If you want to upgrade it though (in case upgrades require the user to re-link and it was no something different going on there)... 🤷

I'm not sure what you want to tell me here, but I my original assumption was that something's off in _my_ setup and not that this is a general issue with everybody using the package.

Anyways, there are two more approvals (including one from the other maintainer), so I'll go ahead and merge.
