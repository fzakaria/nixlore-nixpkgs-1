From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cpufrequtils
Date: Sun, 06 Oct 2024 23:23:50 +0000
Message-ID: <346792.c2395627570@nixpkgs.nixlore.dev>
In-Reply-To: <346792@nixpkgs.nixlore.dev>
References: <346792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346792#issuecomment-2395627570
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe issue with using `fetchurl` instead of `fetchzip` and they recreated tarballs with same content but different compressed value?

I suspect something similar, though it begs the question why did they need to re-package? Perhaps that more of a paranoia discussion than anything, but it is definitely strange to say the least
