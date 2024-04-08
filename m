From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ark-pixel-font: 2023.11.26 -> 2024.04.05
Date: Mon, 08 Apr 2024 17:17:42 +0000
Message-ID: <302617.c2043274070@nixpkgs.nixlore.dev>
In-Reply-To: <302617@nixpkgs.nixlore.dev>
References: <302617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302617#issuecomment-2043274070
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we strictly need python312? if not we should stay on python3 for now.

Yes. Unfortunately, the package depends on Python 3.12. Since it is only a font and no Python code will reach the outputs of the package, it shouldn't cause any incompatibility issues though. I figured that'd be fine.
