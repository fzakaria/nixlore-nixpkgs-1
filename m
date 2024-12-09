From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ankama-launcher
Date: Mon, 09 Dec 2024 10:05:02 +0000
Message-ID: <363509.c2527471770@nixpkgs.nixlore.dev>
In-Reply-To: <363509@nixpkgs.nixlore.dev>
References: <363509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363509#issuecomment-2527471770
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs!

The latest version of `ankama-launcher` is already merged with https://github.com/NixOS/nixpkgs/pull/362515.

Also, your changes are not targeting the right branch. Most changes should go in `master`, if the changes causes mass rebuilds, then it should go in `staging`.
Your commit message is also not following the commit convention.

You can read more about that in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md.
