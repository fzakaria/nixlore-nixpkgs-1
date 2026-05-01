From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-qt/obs: obs segfaults due to fcitx5-qt, using wrong version too.
Date: Fri, 01 May 2026 03:55:39 +0000
Message-ID: <323318.c4357717080@nixpkgs.nixlore.dev>
In-Reply-To: <323318@nixpkgs.nixlore.dev>
References: <323318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323318#issuecomment-4357717080
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also affects `telegram-desktop` also, unsetting QT_IM_MODULE made it work. this is still happening in nixos 25.11
