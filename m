From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add script to automatically update nix-fallback-paths
Date: Mon, 23 Sep 2024 12:42:09 +0000
Message-ID: <343657.c2368105658@nixpkgs.nixlore.dev>
In-Reply-To: <343657@nixpkgs.nixlore.dev>
References: <343657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343657#issuecomment-2368105658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with vendoring to nix releases only is though that we not regularly can rebuild those fallback paths. i.e. let's say we would some vulnerability in curl or openssl. Nix upstream doesn't really track the security of any of its libraries and makes releases based on that. So I am wondering if we should instead have our own release builds in nixpkgs instead that can be bumped independently of nix releases being made.
