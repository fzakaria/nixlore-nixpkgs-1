From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_bluez:_5.75_=E2=86=92_5.76?=
Date: Fri, 28 Jun 2024 06:33:57 +0000
Message-ID: <322127.c2196237990@nixpkgs.nixlore.dev>
In-Reply-To: <322127@nixpkgs.nixlore.dev>
References: <322127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322127#issuecomment-2196237990
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably want to pick https://github.com/bluez/bluez/commit/5ebaeab4164f80539904b9a520d9b7a8307e06e2 as otherwise most HID devices break in funny ways.
