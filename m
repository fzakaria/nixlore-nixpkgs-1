From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] Build failure: coreutils (shred test failure on bcachefs)
Date: Wed, 22 May 2024 16:14:35 +0000
Message-ID: <313700.c2125186870@nixpkgs.nixlore.dev>
In-Reply-To: <313700@nixpkgs.nixlore.dev>
References: <313700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313700#issuecomment-2125186870
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see in the logs:

`FAIL: tests/shred/shred-exact.sh`

Are you testing on some exotic filesystem? See #306760.
