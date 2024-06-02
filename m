From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: make localization resources deterministic
Date: Sun, 02 Jun 2024 17:20:20 +0000
Message-ID: <316655.c2143950820@nixpkgs.nixlore.dev>
In-Reply-To: <316655@nixpkgs.nixlore.dev>
References: <316655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316655#issuecomment-2143950820
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should just build the whole thing from the tarball then?

I personally like building from VCS source, makes it much easier to apply patches etc..

A bit more far-fetched, it might also leave fewer opportunities for an attacker to hide anything in generated artifacts (like the configure script, I suppose?)
