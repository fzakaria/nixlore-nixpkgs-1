From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-bin: don't wrap inside libexec
Date: Fri, 28 Feb 2025 14:48:24 +0000
Message-ID: <384865.c2690828331@nixpkgs.nixlore.dev>
In-Reply-To: <384865@nixpkgs.nixlore.dev>
References: <384865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384865#issuecomment-2690828331
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh you are right, I misread the original patch.

I think this is good. One minor comment is that you don't need to `ln -s` for `/bin/electron` (nor `mkdir -p $out/bin`) in the `installPhase`, so these can be cleaned up.
