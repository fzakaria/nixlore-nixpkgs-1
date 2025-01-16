From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: add sfcgal support
Date: Thu, 16 Jan 2025 21:09:56 +0000
Message-ID: <366650.rc1919198831@nixpkgs.nixlore.dev>
In-Reply-To: <366650@nixpkgs.nixlore.dev>
References: <366650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366650#discussion_r1919198831
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgis.nix b/nixos/tests/postgresql/postgis.nix

Those VM tests are rather heavy, we already have too many of them for postgresql related stuff. I can't even eval them all on my machine.

It seems like both tests added here don't actually require a VM - I assume you could also run them just with `postgresqlTestExtension`?
