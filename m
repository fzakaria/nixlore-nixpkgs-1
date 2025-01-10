From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcl: 2.6.14 -> 2.7.0pre34
Date: Fri, 10 Jan 2025 16:24:35 +0000
Message-ID: <372536.c2583161533@nixpkgs.nixlore.dev>
In-Reply-To: <372536@nixpkgs.nixlore.dev>
References: <372536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372536#issuecomment-2583161533
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting that after replacing 'system:chdir' with 'system::chdir' in the amalgamated asdf.lisp, compile-file now works on it, but load does not work on either the original asdf.lisp or the compiled asdf.o.
