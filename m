From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 5.11.1 -> 5.12.3
Date: Thu, 13 Mar 2025 19:45:25 +0000
Message-ID: <388050.c2722515717@nixpkgs.nixlore.dev>
In-Reply-To: <388050@nixpkgs.nixlore.dev>
References: <388050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388050#issuecomment-2722515717
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a hash mismatch

```
error: hash mismatch in fixed-output derivation '/nix/store/08nqyki1ji1nd7aq2p4h59bgs2s1blwz-source.drv':
        likely URL: https://github.com/telegramdesktop/tdesktop.git
         specified: sha256-foXIxFAE2a9AsHbqJKnqswW5EYSYu54DATKp//ixcVU=
            got:    sha256-M3K9eWqadodGFsXCMe0nLz1yOTVthwXUkzZQ1S7SK10=
error: 1 dependencies of derivation '/nix/store/wgvwh24lpy5rz99mkw1s5n1gz3p4p8q7-telegram-desktop-unwrapped-5.12.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2s973nxli5qlzbkdwxrdx9s78g43kf92-telegram-desktop-5.12.3.drv' failed to build
