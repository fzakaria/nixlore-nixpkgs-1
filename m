From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 25 Mar 2025 07:21:05 +0000
Message-ID: <369283.c2750318536@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2750318536
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the archive content still is not immutable, though: [typst/packages#2043 (comment)](https://github.com/typst/packages/issues/2043#issuecomment-2750190738)

They are not. Packages are allowed to have minor fixes. But for now I suspect we no longer suffer from hash instability using `fetchzip` because I updated the Typst Universe packages today and there is no hash changes (only new packages)
