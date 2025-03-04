From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] otb: init at 9.0.0
Date: Tue, 04 Mar 2025 14:45:28 +0000
Message-ID: <386719.c2697893824@nixpkgs.nixlore.dev>
In-Reply-To: <386719@nixpkgs.nixlore.dev>
References: <386719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386719#issuecomment-2697893824
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like this PR has an older diff. It doesn't use `lib.cmakeBool` for instance.

Hi @GaetanLepage !

That's correct but OTB and it's related dependencies (like shark) doesn't exists in 24.11 to start with, so I don't think other changes can be backported automatically. 

So either this or [earlier PR](https://github.com/NixOS/nixpkgs/pull/386032) has to be merged first, which contains the initial OTB version and it's related related dependencies.

Once 24.11 contains OTB and it's related dependencies then I can automatically backport other changes ([c.f](https://github.com/NixOS/nixpkgs/pull/361648), [c.f](https://github.com/NixOS/nixpkgs/pull/383071) ) or at-least cherry pick and make a manual backport as per required, which is actually what I already did [here](https://github.com/NixOS/nixpkgs/pull/386032).
