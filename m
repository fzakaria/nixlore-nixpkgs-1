From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_signal-desktop(aarch64-linux)_7.36.0_?= =?utf-8?q?=E2=86=92_7.42.0?=
Date: Mon, 10 Mar 2025 16:32:40 +0000
Message-ID: <382881.c2711175766@nixpkgs.nixlore.dev>
In-Reply-To: <382881@nixpkgs.nixlore.dev>
References: <382881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382881#issuecomment-2711175766
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to package it "from source" here: #388586. It's still using prebuilt binaries for some dependencies, just like the official builder, but it should be possible to package them separately.

It's my first electron package so there's likely room for improvement ~and I haven't patched out the Apple emojis yet,~ but other than that it seems to be usable - I've been using it since yesterday with my primary account and haven't noticed any issues.

(For Asahi Linux users: this version uses electron from nixpkgs instead of the packaged one so the `-js-flags=--no-decommit-pooled-pages` workaround is not needed.)
