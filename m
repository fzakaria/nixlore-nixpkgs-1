From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mupen64plus: patch for larger ROMs
Date: Fri, 15 Dec 2023 01:12:04 +0000
Message-ID: <274327.r1782988200@nixpkgs.nixlore.dev>
In-Reply-To: <274327@nixpkgs.nixlore.dev>
References: <274327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274327#pullrequestreview-1782988200
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think we should carry patches unless:
- They're adopted upstream
- Or we need the patch to make the program work for the general use case

However this looks more like a patch to make the program work for your personal use case. It should be easy enough to carry this patch in your personal config if that's the case.

I think you can also try to upstream the patch, this would be the better approach specially because I don't think we have expertise enough to make sure this patch will not cause any issue. If this patch is adopted upstream we can then just bump the packages.
