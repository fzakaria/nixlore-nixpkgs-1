From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Live555 updates
Date: Mon, 15 Jan 2024 22:03:54 +0000
Message-ID: <280963.c1892811099@nixpkgs.nixlore.dev>
In-Reply-To: <280963@nixpkgs.nixlore.dev>
References: <280963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280963#issuecomment-1892811099
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `CXXFLAGS` instead of `NIX_CFLAGS_COMPILE` because the `NIX_` env vars don't have a c++-only equivalent. WFM nixos x86_64 and macos 12 x86_64.
