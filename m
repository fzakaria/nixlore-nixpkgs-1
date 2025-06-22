From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Sun, 22 Jun 2025 11:56:06 +0000
Message-ID: <389291.c2994148917@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2994148917
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's crucial to at least CC the maintainers of touched subsystems.

Yes, it's important. I didn't really know who to ping, but I also didn't want to block the goal of getting an AX25 ham radio test into Nixpkgs just because I didn't know who to ping.

Usually this isn't an issue, as it's suggested by GitHub as to who's code is being touched, but in this case it suggested nobody, so from my perspective, I didn't think I was breaking/touching someone elses code, just introducing new code that impacted nobody, which was wrong (but how was I to know?)

It's pretty important to have code or processes that automatically block mistakes like this from happening, and when that fails you are supposed to introduce something that fixes that instead of pointing fingers or placing blame on the person who introduced the breakage by accident, it is even the subject of this research https://dora.dev/research/ which I heard @davhau give a talk about.
