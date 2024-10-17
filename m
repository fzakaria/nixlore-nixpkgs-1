From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden
Date: Thu, 17 Oct 2024 01:30:42 +0000
Message-ID: <349173.c2418307491@nixpkgs.nixlore.dev>
In-Reply-To: <349173@nixpkgs.nixlore.dev>
References: <349173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349173#issuecomment-2418307491
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For unstable, this is a duplicate of https://github.com/NixOS/nixpkgs/issues/348920 and fixed in https://github.com/NixOS/nixpkgs/pull/348862

For nixos-24.05 (at c0b1da36f7c34a7146501f684e9ebdf15d2bebf8), I cannot reproduce, and it is successfully built on Hydra in the latest eval (see [build](https://hydra.nixos.org/build/274632550)). Perhaps you are not actually using 24.05?
