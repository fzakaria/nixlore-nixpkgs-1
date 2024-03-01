From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 01 Mar 2024 18:42:03 +0000
Message-ID: <286522.c1973734649@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1973734649
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proper fcitx5 support for plasma 6 is now in place.

```nix
i18n.inputMethod.fcitx5.waylandFrontend = true;
i18n.inputMethod.fcitx5.plasma6Support = true;
```
