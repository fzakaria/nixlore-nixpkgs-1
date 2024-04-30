From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_2: 3.2.3 -> 3.2.4
Date: Tue, 30 Apr 2024 12:01:00 +0000
Message-ID: <306826.c2085141650@nixpkgs.nixlore.dev>
In-Reply-To: <306826@nixpkgs.nixlore.dev>
References: <306826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306826#issuecomment-2085141650
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next step then.

Is to test the failing packages in master, which I did in `x86_64-linux`, they build fine in master:
* rubyPackages_3_2.curses
* rubyPackages_3_2.hpricot
* rubyPackages_3_2.ncursesw
* rubyPackages_3_2.ovirt-engine-sdk

Try to build them with your proposed changes, it should build.
If not, it's necessary to investigate what is breaking.
