From: "Forthoney" <Forthoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11-570.144-6.15.drv: fatal error: nv-dmabuf.h: No such file or directory
Date: Mon, 09 Jun 2025 14:07:20 +0000
Message-ID: <412299.c2955904874@nixpkgs.nixlore.dev>
In-Reply-To: <412299@nixpkgs.nixlore.dev>
References: <412299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412299#issuecomment-2955904874
X-GitHub-Login: Forthoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#412157](https://github.com/NixOS/nixpkgs/pull/412157) are they related ? will this backport to 25.05 ?

If @Kiskae is correct that this issue was fixed in 575.57.08, #412157 would probably fix this issue. Not sure if they intend to backport
