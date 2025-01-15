From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Wed, 15 Jan 2025 16:05:49 +0000
Message-ID: <360151.c2593332964@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2593332964
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @adrian-gierakowski I just found some time to take a further look at this problem. I see that all the Android tests in devenv are passing now! It's not clear why we blocked this PR! BTW, isn't devenv's problem out of scope for this PR? I think we should merge this one, since it already solved the problem in #359918, then later fix up comming issues. What do you think?

Yes, it was most likely a devenv issue. My intention was to test this PR with a project which both builds and then runs an app in an emulator. Let me try again tonight.
