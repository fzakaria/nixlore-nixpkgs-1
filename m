From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.2 -> 3.0.9
Date: Sat, 14 Jun 2025 14:55:50 +0000
Message-ID: <415707.c2972813370@nixpkgs.nixlore.dev>
In-Reply-To: <415707@nixpkgs.nixlore.dev>
References: <415707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415707#issuecomment-2972813370
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the completion commands are quick i'm not entirely comfortable with a timeout of 1, a slow builder would then be prone to produce empty completions making the build unreproducible
