From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.pytensor
Date: Sat, 16 Dec 2023 00:26:38 +0000
Message-ID: <274566.c1858636296@nixpkgs.nixlore.dev>
In-Reply-To: <274566@nixpkgs.nixlore.dev>
References: <274566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274566#issuecomment-1858636296
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't seen this hash mismatch before but it should be fixed in #273654, but the more serious problem is that  `jaxlib` is broken so even after fixing the hash or updating `pytensor` it won't be buildable.
