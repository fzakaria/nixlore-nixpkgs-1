From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Tue, 01 Oct 2024 13:15:10 +0000
Message-ID: <334243.c2385786364@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2385786364
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current PR is broken on x86_64 as the default sdk is 10.12 (as @reckenrode told me)

@bmanuel after some attempts I can patch the vendored dependency and build a kext and a dext version accordingly 

Is it worth it tho?

We could just have an assert on Darwin version and build with the new sdk
