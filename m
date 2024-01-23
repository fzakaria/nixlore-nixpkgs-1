From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cc-wrapper: add `trivialautovarinit` hardening flag support
Date: Tue, 23 Jan 2024 21:43:29 +0000
Message-ID: <282638.c1906968916@nixpkgs.nixlore.dev>
In-Reply-To: <282638@nixpkgs.nixlore.dev>
References: <282638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282638#issuecomment-1906968916
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does feel like we're going to have to bite the bullet at some point and document all the hardening flags. Really, it would be nice to be able to just direct people at the compiler/linker documentation for the equivalent options - but that is often rather brief documentation that often doesn't really explain the full security relevance of the options. Guess we could link to sections of https://best.openssf.org/Compiler-Hardening-Guides/Compiler-Options-Hardening-Guide-for-C-and-C++.html
