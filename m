From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbsd.{sys,stand}: Pin clang18 & make useful running out of a nix store
Date: Thu, 03 Sep 2026 17:58:54 +0000
Message-ID: <371695.c5529910794@nixpkgs.nixlore.dev>
In-Reply-To: <371695@nixpkgs.nixlore.dev>
References: <371695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371695#issuecomment-5529910794
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will likely need to upgrade the version of openbsd we package. It can be done but it'll be a nightmare especially if anyone expects NixBSD to boot with it. I suspect that nobody actually does which means we can let it rot, but just getting it to build might be a burden...
