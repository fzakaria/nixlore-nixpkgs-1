From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pict-rs_0_3: drop
Date: Wed, 21 Aug 2024 22:16:33 +0000
Message-ID: <336077.c2303104809@nixpkgs.nixlore.dev>
In-Reply-To: <336077@nixpkgs.nixlore.dev>
References: <336077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336077#issuecomment-2303104809
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it’s related to the environment variable changes listed in the [0.3 to 0.4 migration guide](https://git.asonix.dog/asonix/pict-rs/src/tag/v0.4.8#0-3-to-0-4-migration-guide), in particular `PICTRS__OLD_DB__PATH`? I could include those in the error message along with the package.
