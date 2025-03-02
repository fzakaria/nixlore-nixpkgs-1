From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [24.11] otb: init at 9.0.0
Date: Sun, 02 Mar 2025 12:06:49 +0000
Message-ID: <386032.c2692700465@nixpkgs.nixlore.dev>
In-Reply-To: <386032@nixpkgs.nixlore.dev>
References: <386032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386032#issuecomment-2692700465
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GaetanLepage !

I have applied all the suggested changes. Will it be possible to merge this ?

This is just a backport of [OTB 9.0.0](https://github.com/NixOS/nixpkgs/pull/325630) as OTB is broken in unstable branch and until [PR](https://github.com/NixOS/nixpkgs/pull/383071) is merged we don't have a working version for OTB so backporting to stable version branch as it seems to build fine.
