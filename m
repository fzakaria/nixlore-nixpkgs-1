From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 20.18.0 -> 22.11.0
Date: Wed, 13 Nov 2024 22:37:03 +0000
Message-ID: <352123.c2474963320@nixpkgs.nixlore.dev>
In-Reply-To: <352123@nixpkgs.nixlore.dev>
References: <352123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352123#issuecomment-2474963320
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `nodejs_22` bump part of this should probably go to `master` so that 24.11 gets it.

It can also skip it, the only difference between 22.10.0 and 22.11.0 is that the internal bit for LTS has been flipped from 0 to 1: https://github.com/nodejs/node/compare/v22.10.0...v22.11.0
