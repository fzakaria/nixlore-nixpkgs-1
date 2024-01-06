From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openexr 3
Date: Sat, 06 Jan 2024 23:57:36 +0000
Message-ID: <279061.c1879882938@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061#issuecomment-1879882938
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The find-n-replace without checking what each application is compatible with seems like a terrible idea, especially since this PR proposes removing v2. If something ends up broken, then we have to reopen a PR to get v2 repackaged? 

Arch, Fedora, Alpine, Void seems like a very odd definition of "all the big distros" as well. We should make a decisions that make sense for NixOS, not follow what others are doing.
