From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fpylll: fix standalone usage
Date: Fri, 20 Jun 2025 14:12:06 +0000
Message-ID: <418448.c2991783783@nixpkgs.nixlore.dev>
In-Reply-To: <418448@nixpkgs.nixlore.dev>
References: <418448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418448#issuecomment-2991783783
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix! I think cysignals shouldn't be in `nativeBuildInputs` (pre-existing), but I can fix this later.
