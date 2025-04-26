From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] teleport_17: 17.4.2 -> 17.4.5; teleport_16: 16.5.0 -> 16.5.3; teleport_15: 15.4.30 -> 15.4.33
Date: Sat, 26 Apr 2025 17:36:21 +0000
Message-ID: <401346.c2832463623@nixpkgs.nixlore.dev>
In-Reply-To: <401346@nixpkgs.nixlore.dev>
References: <401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401346#issuecomment-2832463623
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I see what you mean. Yes, build is already (on `release-24.11`) currently failing. The last update was still built with a working version of nodejs_20 and thus is cached. So you vote for merging this?
