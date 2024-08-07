From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 14:54:02 +0000
Message-ID: <332983.c2273670591@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#issuecomment-2273670591
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or perhaps disable this substitution for Darwin. I wonder what comes out in those files anyway.

As is, we can run the whole `postInstall` only on Linux. Unless we have a dawin maintainer who is willing to take of this, I do not see another option.
