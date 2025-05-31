From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Sat, 31 May 2025 09:37:17 +0000
Message-ID: <398813.c2924791061@nixpkgs.nixlore.dev>
In-Reply-To: <398813@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#issuecomment-2924791061
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will the old geph 4.x remain usable for NixOS 25.05 stable, until November? Or should this update be backported anyway?

I tested Geph 4.99.16 and it still works properly at the moment, except that it requires using the legacy user authentication method. According to the author's previous statement, the kernels of Geph 4.99 and Geph 5 are almost identical, so it should remain functional for quite some time.

However, considering that the current Geph GUI is non-free software, backporting updates might be worthwhile.
