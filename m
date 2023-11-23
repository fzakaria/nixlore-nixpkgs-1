From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "chromium: add libglvnd to rpath"
Date: Thu, 23 Nov 2023 01:03:53 +0000
Message-ID: <269308.c1823710282@nixpkgs.nixlore.dev>
In-Reply-To: <269308@nixpkgs.nixlore.dev>
References: <269308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269308#issuecomment-1823710282
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented what is hopefully a proper fix in #269345 which can supersede this one, since it also removes libglvnd
