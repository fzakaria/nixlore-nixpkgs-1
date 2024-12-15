From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscavmgr: 0.4.2 -> 0.4.3
Date: Sun, 15 Dec 2024 11:36:43 +0000
Message-ID: <364959.c2543838315@nixpkgs.nixlore.dev>
In-Reply-To: <364959@nixpkgs.nixlore.dev>
References: <364959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364959#issuecomment-2543838315
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are git dependencies that mean that isn't possible.

That is true for `fetchCargoTarball` but not for the new `fetchCargoVendor`.
