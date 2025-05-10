From: "Krsnik" <Krsnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typstPackages: skip build phase
Date: Sat, 10 May 2025 10:29:12 +0000
Message-ID: <405676.c2868728909@nixpkgs.nixlore.dev>
In-Reply-To: <405676@nixpkgs.nixlore.dev>
References: <405676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405676#issuecomment-2868728909
X-GitHub-Login: Krsnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typst hosts every version of every package in [this](https://github.com/typst/packages/tree/main/packages/preview) GitHub repository. So I don't really see a better way to do this, since this is how they do it.
But Typst packages are just static files which don't need building. They only need to be copied to the store, so the computational effort should be minimal.
