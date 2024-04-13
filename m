From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: add update script
Date: Sat, 13 Apr 2024 19:33:47 +0000
Message-ID: <303885.c2053739559@nixpkgs.nixlore.dev>
In-Reply-To: <303885@nixpkgs.nixlore.dev>
References: <303885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303885#issuecomment-2053739559
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend testing to run script locally in the update script directory and also at top-level of nixpkgs.
Depending on how the script is triggered, it may be meaningful. IIRC, the bot uses top-level. And maintainers often trigger locally.

Ie. avoid absolute references to files.
