From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Wed, 13 Nov 2024 12:49:14 +0000
Message-ID: <352579.c2473527752@nixpkgs.nixlore.dev>
In-Reply-To: <352579@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#issuecomment-2473527752
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you should use `fetchpatch2` instead of `fetchpatch`. I couldn't find clear guidelines on this question though.
