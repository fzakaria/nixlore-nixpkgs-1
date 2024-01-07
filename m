From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-still: 7.5.7.1 -> 7.5.9.2, libreoffice-fresh: 7.6.2.1 -> 7.6.4.1, libreoffice-bin: 7.5.5 -> 7.6.4
Date: Sun, 07 Jan 2024 11:13:37 +0000
Message-ID: <279007.c1880027579@nixpkgs.nixlore.dev>
In-Reply-To: <279007@nixpkgs.nixlore.dev>
References: <279007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279007#issuecomment-1880027579
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After disabling some assertions coming from [a recent fix](https://gerrit.libreoffice.org/c/core/+/157533) on the fresh variant it looks. Upstream disabled the test on macOS so it should not be a big deal.
