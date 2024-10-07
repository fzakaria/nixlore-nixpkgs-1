From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.4.3 -> 1.14.5
Date: Mon, 07 Oct 2024 09:31:43 +0000
Message-ID: <345946.c2396406193@nixpkgs.nixlore.dev>
In-Reply-To: <345946@nixpkgs.nixlore.dev>
References: <345946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345946#issuecomment-2396406193
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python31{1,2}Packages.torchrl`: @GaetanLepage

This one is surely a false positive caused by some flakiness.
I was able to build `python312Packages.torchrl` just fine from this very branch.
