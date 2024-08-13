From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPgrxExtension: avoid empty RUSTFLAGS
Date: Tue, 13 Aug 2024 11:32:44 +0000
Message-ID: <333982.c2286022204@nixpkgs.nixlore.dev>
In-Reply-To: <333982@nixpkgs.nixlore.dev>
References: <333982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333982#issuecomment-2286022204
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can verify, https://github.com/NixOS/nixpkgs/commit/2a13929e1f191b3690dd2f2db13098b04adb9043 broke build of some extensions on our end.
This commit let us build them again.
