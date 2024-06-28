From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 5.4.0 -> 5.5.1
Date: Fri, 28 Jun 2024 08:47:14 +0000
Message-ID: <322907.c2196431040@nixpkgs.nixlore.dev>
In-Reply-To: <322907@nixpkgs.nixlore.dev>
References: <322907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322907#issuecomment-2196431040
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 322907` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- gen-oath-safe
- yubikey-manager
- yubikey-manager-qt
- yubikey-manager.dist
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

Still get the same error when running as @Lassulus did.

https://github.com/NixOS/nixpkgs/issues/202295 seems to be related

Also, yubikey-manager-qt seems is unmaintained (see [NOTE](https://github.com/Yubico/yubikey-manager-qt)), maybe we should just drop it?
