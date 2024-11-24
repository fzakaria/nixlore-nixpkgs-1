From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: iptsd
Date: Sun, 24 Nov 2024 06:10:17 +0000
Message-ID: <358627.c2495832583@nixpkgs.nixlore.dev>
In-Reply-To: <358627@nixpkgs.nixlore.dev>
References: <358627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358627#issuecomment-2495832583
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're using an ancient version of nixos-hardware that doesn't include https://github.com/NixOS/nixos-hardware/commit/27487bcd12139b8b20442252e1fc3895d4394ce1.
