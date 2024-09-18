From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.24.8 -> 1.24.9
Date: Wed, 18 Sep 2024 22:16:16 +0000
Message-ID: <342857.c2359498934@nixpkgs.nixlore.dev>
In-Reply-To: <342857@nixpkgs.nixlore.dev>
References: <342857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342857#issuecomment-2359498934
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we might be able to fix pymupdf (which also updated), but there's a critical build problem with the c/c++ interfaces: [C++ bindings cannot be compiled for non-x86 platforms using Buildroot](https://bugs.ghostscript.com/show_bug.cgi?id=708041)

Going to close this for now and watch the c++ bindings bug.
