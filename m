From: "nils-van-zuijlen" <nils-van-zuijlen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_pluggy_1.4.0_=E2=86=92_1.5.0?=
Date: Mon, 01 Jul 2024 12:17:36 +0000
Message-ID: <323787.c2199994310@nixpkgs.nixlore.dev>
In-Reply-To: <323787@nixpkgs.nixlore.dev>
References: <323787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323787#issuecomment-2199994310
X-GitHub-Login: nils-van-zuijlen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using other packages installed in a virtualenv that use recent pytest, they crash because some variables do not exist. Using pluggy 1.5.0 fixes it.
