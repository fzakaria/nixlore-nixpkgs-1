From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aiogram
Date: Thu, 28 Dec 2023 22:00:50 +0000
Message-ID: <277097.c1871515741@nixpkgs.nixlore.dev>
In-Reply-To: <277097@nixpkgs.nixlore.dev>
References: <277097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277097#issuecomment-1871515741
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem like it was ever built successfully after `2.25.1 -> 3.0.0` update:
https://github.com/NixOS/nixpkgs/commit/2586fb4407a05cf4b8ef51977c29fbbd6cbaf530
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python310Packages.aiogram.x86_64-linux
Because there is just no `setup.py` in that version any more:
https://github.com/aiogram/aiogram/blob/v2.25.1/setup.py
https://github.com/aiogram/aiogram/blob/v3.0.0/setup.py
https://github.com/aiogram/aiogram/commit/bdae5fb026ab3b6a0f97e4d6aed3b9b7ebd85e06#diff-60f61ab7a8d1910d86d9fda2261620314edcae5894d5aaa236b821c7256badd7
