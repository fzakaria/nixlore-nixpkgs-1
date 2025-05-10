From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typstPackages: skip build phase
Date: Sat, 10 May 2025 09:40:22 +0000
Message-ID: <405676.c2868699089@nixpkgs.nixlore.dev>
In-Reply-To: <405676@nixpkgs.nixlore.dev>
References: <405676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405676#issuecomment-2868699089
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is going to trigger an awful lot of rebuilds. Those are mostly typst packages, due to us seemingly shipping every version of each package at once?
