From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add nvidia-ctk with nvidia-container-toolkit
Date: Mon, 03 Jun 2024 15:34:47 +0000
Message-ID: <316910.r2094220165@nixpkgs.nixlore.dev>
In-Reply-To: <316910@nixpkgs.nixlore.dev>
References: <316910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316910#pullrequestreview-2094220165
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@rutrum Thanks for this fix. I think `nvidia-ctk` is indeed missing. The change is fine from my side.

Two things should be fixed with the PR tough:
1. Squash the two commits so there is only 1
2. Target the `master` branch instead of `nixos-24.05`
