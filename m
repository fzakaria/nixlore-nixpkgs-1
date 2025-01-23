From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Thu, 23 Jan 2025 03:39:00 +0000
Message-ID: <371082.c2608779607@nixpkgs.nixlore.dev>
In-Reply-To: <371082@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#issuecomment-2608779607
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it with `nix-build -A nixosTests.binary-cache`.
