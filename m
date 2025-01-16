From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: add sfcgal support
Date: Thu, 16 Jan 2025 21:42:23 +0000
Message-ID: <366650.rc1919257943@nixpkgs.nixlore.dev>
In-Reply-To: <366650.rc1919198831@nixpkgs.nixlore.dev>
References: <366650@nixpkgs.nixlore.dev> <366650.rc1919198831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366650#discussion_r1919257943
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgis.nix b/nixos/tests/postgresql/postgis.nix

And actually postgis seems to already have a passthru.tests.extension, which more or less test the same thing.
