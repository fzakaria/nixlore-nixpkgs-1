From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sun, 08 Sep 2024 05:46:21 +0000
Message-ID: <264126.c2336556636@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2336556636
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry for giving the wrong impression! Fixing the Maxima issue is not urgent, and this PR does not need to be reverted. `maxima-ecl` itself didn't break, the failure was just for the custom version of Maxima used on Sage, and just on aarch64-darwin.
