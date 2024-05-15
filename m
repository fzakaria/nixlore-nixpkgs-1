From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 15 May 2024 08:33:17 +0000
Message-ID: <311770.c2111898406@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2111898406
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add a new patch, link-unversioned, which fixes an issue with some software expecting libexpect.so when only libexpect.so.1 is present, or possibly vice versa? It has been so long that the precise nature of this beast is lost to me.

This looks really weird, and I'd like to understand why it only affects FreeBSD, so it'd be great to have more information on this.
