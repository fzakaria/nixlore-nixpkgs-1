From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2023.09.01 -> 2024.01.23
Date: Tue, 06 Feb 2024 22:57:08 +0000
Message-ID: <286012.c1930909002@nixpkgs.nixlore.dev>
In-Reply-To: <286012@nixpkgs.nixlore.dev>
References: <286012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286012#issuecomment-1930909002
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream responded that `crda` is not needed for kernels 4.16 and above (`nixpkgs` does not ship so old kernels).

Proposed a `crda` removal and `wireless-regdb` update as:
- https://github.com/NixOS/nixpkgs/pull/286832
