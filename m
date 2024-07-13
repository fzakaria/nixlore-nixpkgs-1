From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Sat, 13 Jul 2024 10:23:48 +0000
Message-ID: <326770.c2226848588@nixpkgs.nixlore.dev>
In-Reply-To: <326770@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#issuecomment-2226848588
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @prusnak. TelegramSwift updates quite frequently (it also has a [beta channel][beta]), includes an auto-updater which I am not sure how to disable and is most likely hard to build from source without XCode. If this derivation does not build it from source, then it's just a permanently outdated mirror of MAS.
Also, its GitHub repo is not friendly (i.e. does not have version tags and most of the commits are named `- bugfixes`).

[beta]: https://install.appcenter.ms/users/keepcoder/apps/Telergam-Beta-Updated/distribution_groups/public
