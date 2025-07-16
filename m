From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Wed, 16 Jul 2025 20:29:04 +0000
Message-ID: <349198.c3080392057@nixpkgs.nixlore.dev>
In-Reply-To: <349198@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#issuecomment-3080392057
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This software is honestly a bit too annoying to try and package. There's a lot of tiny little inconsistencies in random places both in the building of the software and the execution of it. Furthermore, from surface-level testing on Arch Linux, it doesn't function super well, and occasionally not at all.

As such, I do not believe I am the most capable person to push this PR through, nor will I sufficiently be able to maintain it. I apologize for how long it took for me to test, iterate, and finally re-attempt supporting this package.
