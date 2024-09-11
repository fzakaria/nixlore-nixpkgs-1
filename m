From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgee, libgda, zile: fix compiling with clang
Date: Wed, 11 Sep 2024 05:49:30 +0000
Message-ID: <341109.c2342677386@nixpkgs.nixlore.dev>
In-Reply-To: <341109@nixpkgs.nixlore.dev>
References: <341109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341109#issuecomment-2342677386
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible it is using old generated C files from the tarball? Would `autoreconfHook` fix that?


**Edit:** Looks like at least libgda does use it so :crying_cat_face: 


**Edit:** Ah, the file is not generated, we would need to backport https://gitlab.gnome.org/GNOME/libgda/-/commit/7abf8273674b42d9efc054f308c7e7a31120d03c
