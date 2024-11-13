From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pylibjpeg-libjpeg: enable tests
Date: Wed, 13 Nov 2024 01:47:49 +0000
Message-ID: <330028.c2472144647@nixpkgs.nixlore.dev>
In-Reply-To: <330028@nixpkgs.nixlore.dev>
References: <330028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330028#issuecomment-2472144647
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I fixed the previous `gdcm` build failure on Darwin in another PR but there's now a new Darwin-specific error in that dependency.
> 
> So was it finally resolved? I think we can temporarily not enable test before solving the problem.

It was possible to remove `gdcm` from the test inputs.
