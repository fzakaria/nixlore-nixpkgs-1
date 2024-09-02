From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ArmCord_3.2.8_=E2=86=92_3.3.0?=
Date: Mon, 02 Sep 2024 20:37:51 +0000
Message-ID: <337234.c2325282384@nixpkgs.nixlore.dev>
In-Reply-To: <337234@nixpkgs.nixlore.dev>
References: <337234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337234#issuecomment-2325282384
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to package this using Electron 31 since that's available, and it seems to be working stably. I looked at the ArmCord source and it doesn't look like it relies on anything Electron 32-specific, so I'll try to put out a PR.
