From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscavmgr: 0.4.2 -> 0.4.3
Date: Sat, 14 Dec 2024 19:48:20 +0000
Message-ID: <364959.r2504246307@nixpkgs.nixlore.dev>
In-Reply-To: <364959@nixpkgs.nixlore.dev>
References: <364959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364959#pullrequestreview-2504246307
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `fetchCargoVendor` to avoid vendoring the lock file.
