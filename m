From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 15 Jun 2024 17:24:47 +0000
Message-ID: <307068.c2170399358@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2170399358
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, there's a pretty nasty bug / non-obvious behavior in upstream systemd 256 involving the invocation of `systemd-tmpfiles --purge`: https://github.com/systemd/systemd/issues/33349
