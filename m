From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_rpm_4.18.1_=E2=86=92_4.19.0?=
Date: Wed, 11 Oct 2023 23:53:28 +0000
Message-ID: <260559.c1758708366@nixpkgs.nixlore.dev>
In-Reply-To: <260559@nixpkgs.nixlore.dev>
References: <260559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260559#issuecomment-1758708366
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.19.0 brings cmake compilation support, which should enable cross compilation out of the box.

i took a stab at the upgrade, but i can't do the testing to ensure it actually works under typical uses, and there was a lot of magic in the nix package that i don't understand. still, hopefully something to start with: <https://github.com/NixOS/nixpkgs/pull/260558>
