From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litestream: fix CVE-2024-41254 by adding SSH host key verification
Date: Thu, 03 Jul 2025 06:15:16 +0000
Message-ID: <421926.c3030987928@nixpkgs.nixlore.dev>
In-Reply-To: <421926@nixpkgs.nixlore.dev>
References: <421926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421926#issuecomment-3030987928
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could've just `fetchpatch` the patch, it's only necessary to bring them in, when the source is unstable or when the package is used in bootstrapping the stdenv
