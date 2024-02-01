From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrapper: pass trusted argv[0] to the privileged executable
Date: Thu, 01 Feb 2024 20:09:17 +0000
Message-ID: <285588.c1922148522@nixpkgs.nixlore.dev>
In-Reply-To: <285588@nixpkgs.nixlore.dev>
References: <285588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285588#issuecomment-1922148522
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that a mitigation has been merged, what do you think about rebasing this on top of master?

It is maybe too risky to be backported on stable but it would still be an improvement if we can ship it with the next release. The less untrusted inputs the better I would say 😀
