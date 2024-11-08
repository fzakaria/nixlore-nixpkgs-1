From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minver: bump to 2.3.17
Date: Fri, 08 Nov 2024 22:15:58 +0000
Message-ID: <354586.c2465835017@nixpkgs.nixlore.dev>
In-Reply-To: <354586@nixpkgs.nixlore.dev>
References: <354586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354586#issuecomment-2465835017
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair.

Earlier versions will be unable to substitute, which makes nixpkgs a fairly expensive proposition. The solution is then to upgrade nix, and this kinda achieves the same effect, even though it does not break eval.

That being said, I'm fine with not doing this change, if that means we don't have to wait for minver changes to switch the compression algorithm.
