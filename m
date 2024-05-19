From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 18:21:07 +0000
Message-ID: <312887.c2119320686@nixpkgs.nixlore.dev>
In-Reply-To: <312887@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#issuecomment-2119320686
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgive the bikeshedding, but why `share`? A JVM is mostly object files, so I'd have expected `$out/lib/jvm` (and this is a closer match to the `/usr/lib/jvm` path expected by Gradle and SBT).

**Edit:** Oops, I see this was already raised [here](https://github.com/NixOS/nixpkgs/pull/312887/files#r1606061460).
