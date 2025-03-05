From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] otb: init at 9.0.0
Date: Wed, 05 Mar 2025 02:47:00 +0000
Message-ID: <386719.c2699625138@nixpkgs.nixlore.dev>
In-Reply-To: <386719@nixpkgs.nixlore.dev>
References: <386719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386719#issuecomment-2699625138
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GaetanLepage !

Let me try to explain a bit more, I think possibly what you were suggesting is to probably automatically backport [this](https://github.com/NixOS/nixpkgs/pull/383071).

However as I mentioned [earlier](https://github.com/NixOS/nixpkgs/pull/386719#issuecomment-2697893824) it won't work as initial PR for OTB hasn't been backported  to 24.11 and it needs to be backported first to allow successive PR (commits) to be backported automatically. You can see [here](https://github.com/NixOS/nixpkgs/pull/383071#issuecomment-2699612813), I already added the backport label just to show that it would fail and it failed. It would have worked if this or [earlier PR](https://github.com/NixOS/nixpkgs/pull/386032) would have been merged first.

Please help to merge this!
