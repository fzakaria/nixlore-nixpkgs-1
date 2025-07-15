From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Tue, 15 Jul 2025 00:58:45 +0000
Message-ID: <409797.c3071559632@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3071559632
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small issue with `cpeParts`, we should add a `part` field for either "a" for application, "o" for operating system, (and "h" for hardware device but unlikely to ever be used in nixpkgs).  See section 5.3.3.1 in the linked CPE schema doc from NIST.


[1]  https://nvlpubs.nist.gov/nistpubs/Legacy/IR/nistir7695.pdf
