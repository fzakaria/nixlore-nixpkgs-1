From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: fix internal compiler error on aarch64
Date: Mon, 14 Apr 2025 13:59:55 +0000
Message-ID: <398407.c2801814034@nixpkgs.nixlore.dev>
In-Reply-To: <398407@nixpkgs.nixlore.dev>
References: <398407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398407#issuecomment-2801814034
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt https://github.com/NixOS/nixpkgs/pull/377785 on top of this branch and confirmed the GCC 14 patch fixed the torch 2.6.0 build issue on aarch64.
