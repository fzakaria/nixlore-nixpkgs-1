From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix build on x86_64-darwin
Date: Mon, 12 Aug 2024 21:54:59 +0000
Message-ID: <333985.c2284970311@nixpkgs.nixlore.dev>
In-Reply-To: <333985@nixpkgs.nixlore.dev>
References: <333985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333985#issuecomment-2284970311
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also proposed to apply this patch unconditionally in `staging` as:
- https://github.com/NixOS/nixpkgs/pull/334246
