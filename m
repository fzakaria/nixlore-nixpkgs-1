From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: 0-unstable-2024-01-02 -> 0-unstable-2024-09-15
Date: Tue, 10 Sep 2024 10:36:30 +0000
Message-ID: <335482.c2340296856@nixpkgs.nixlore.dev>
In-Reply-To: <335482@nixpkgs.nixlore.dev>
References: <335482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335482#issuecomment-2340296856
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SebTM 
right, my bad I tested against the wrong version!
incompatibilities were introduced here mostly https://github.com/DHowett/framework-laptop-kmod/commit/6ee08ebb558627863236ff00fab98d25f582ac01

the thing is, it does builld for current kernels but not on 6.11, which soon might get on to our linuxPackages_latest.

I made a small PR upstream to fix that: DHowett/framework-laptop-kmod#24
