From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: init at 0.1.5
Date: Tue, 25 Jun 2024 23:29:31 +0000
Message-ID: <322492.c2190198291@nixpkgs.nixlore.dev>
In-Reply-To: <322492@nixpkgs.nixlore.dev>
References: <322492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322492#issuecomment-2190198291
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good for x86 Linux, but aarch64 needs a different hash
https://github.com/NixOS/nixpkgs/pull/322492/checks?check_run_id=26677101495

I did something like that in an older version of Verible
https://github.com/NixOS/nixpkgs/blob/7349690c86059b6e8ae84531a1b16d826678228f/pkgs/development/tools/language-servers/verible/default.nix#L51-L54

... and Darwin seems to be completely broken, so maybe just build for Linux now.
