From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Sun, 07 Jul 2024 05:01:48 +0000
Message-ID: <324183.c2212323416@nixpkgs.nixlore.dev>
In-Reply-To: <324183@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#issuecomment-2212323416
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure AUR doesn't copy everything? Maybe I'm misreading [the PKGBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=avdump3-bin) but it looks like they also copy all the files.

I suppose it would likely be safe to at least delete the aarch64-specific files when building on x86_64... But I hesitate to wantonly delete files without understanding their purpose.
