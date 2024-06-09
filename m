From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 09 Jun 2024 21:26:35 +0000
Message-ID: <274052.c2156797394@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-2156797394
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheArcaneBrony I pushed [some commits](https://github.com/TheArcaneBrony/nixpkgs/compare/master...teutat3s:nixpkgs:draupnir-pr) to my fork of this branch, feel free to cherry-pick or copy-paste. I added a test case for standalone `draupnir` and some small fixes. Tests pass for me with these changes.

EDIT: Relevant, because currently ofborg says: `The following builds were skipped because they don't evaluate on x86_64-linux: draupnir.passthru.tests`
