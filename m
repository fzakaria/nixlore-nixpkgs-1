From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pyrad: fix build failing
Date: Thu, 09 May 2024 07:58:15 +0000
Message-ID: <310187.c2102152338@nixpkgs.nixlore.dev>
In-Reply-To: <310187@nixpkgs.nixlore.dev>
References: <310187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310187#issuecomment-2102152338
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken the liberty to update pyrad from `2.4` to `2.4-unstable-2023-06-13` as a lot of the patches are solved issues upstream.
https://github.com/pyradius/pyrad/commit/ffe182a44909e8f8278fb3e2ea052ddc097b48b9
https://github.com/pyradius/pyrad/commit/0d5237d6df4d937aab63a82e0a7c4dc18e58ed88
