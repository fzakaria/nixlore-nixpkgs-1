From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 09 Dec 2023 00:19:02 +0000
Message-ID: <272380.c1847997835@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1847997835
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got this in a shape suitable for most Gradle derivations currently in nixpkgs, should I try converting more derivations to the setup hook? I'm slightly familiar with them from my previous attempt at creating a builder for Gradle. If possible, I'd like to get a review of the public interface (what you see in the latest commit, the attr names and such) before continuing.

~~Also, should I undo some deps.json optimizations to have slightly smaller diffs (which would add up to 5% to deps.json size), or is raw size the priority?~~ reverted some optimizations, but brought a little more improvements
