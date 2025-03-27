From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.setuptools-scm: roll back tomli for < 3.11 support
Date: Thu, 27 Mar 2025 10:41:44 +0000
Message-ID: <393122.c2757563017@nixpkgs.nixlore.dev>
In-Reply-To: <393122@nixpkgs.nixlore.dev>
References: <393122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393122#issuecomment-2757563017
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well okay, if that is the supposed thought behind your solution then i get it.

i just rather have old, than non functioning packages. but we should notice that it breaks when building the dependent tree right in pr review?

i'm gonna honor your experience and go with your approach.
