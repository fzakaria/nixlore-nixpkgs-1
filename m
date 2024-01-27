From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sat, 27 Jan 2024 22:17:20 +0000
Message-ID: <264126.c1913351839@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-1913351839
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Thanks for the heads up — apologies for letting this sit in stasis. The only thing I couldn't fix were the Cython linker warnings (and sympow, which fundamentally cannot work on aarch64-darwin), but I will try to rebase on top of the 10.2 update to fix that.
