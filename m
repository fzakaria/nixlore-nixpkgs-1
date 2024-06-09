From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeStaticBinaries: support linking with lld
Date: Sun, 09 Jun 2024 16:19:14 +0000
Message-ID: <307406.c2156685374@nixpkgs.nixlore.dev>
In-Reply-To: <307406@nixpkgs.nixlore.dev>
References: <307406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307406#issuecomment-2156685374
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be not an issue any more. Idk why I needed this in the past, but nowadays just `-static` is enough.
