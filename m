From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: 1.08.1 -> 1.08.2
Date: Thu, 05 Jun 2025 20:27:36 +0000
Message-ID: <412253.c2946092283@nixpkgs.nixlore.dev>
In-Reply-To: <412253@nixpkgs.nixlore.dev>
References: <412253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412253#issuecomment-2946092283
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lzip` (very close `xz` sibling) is now needed to unpack `.tar.lz` source tarball. Upstream does not provide `.tar.xz` anymore.
