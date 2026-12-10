From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] telegram-desktop: 7.4.4 -> 7.5.3
Date: Thu, 10 Dec 2026 01:58:27 +0000
Message-ID: <595331.c7572283870@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7572283870
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210015827.JAjIAQdM2VKh4NIEpiKsprUIC91K1064-lQQNWXrQ6w@z>

> > > `@WidgetBotApp` on the test server people say.
>
> > Doesn't seem to work with the patch on macos, does work on linux though:
>
> Probably due to nixpkgs strip by default? testing.

Still not working:

dyld[77949]: Library not loaded: /nix/store/n6r9h29fl1nl2yym40g9vbp0ad12jp3b-gettext-1.0/lib/libintl.8.dylib
  Referenced from: <703F1ED0-5C2A-358D-BD14-DEFB5E7C96C0> /nix/store/lbdmakyhiyy6z7g3wnp6ynb8f4rrjlwa-telegram-desktop-7.5.1/Applications/Telegram.app/Contents/Helpers/TelegramWidgetHelper
  Reason: tried: '/nix/store/n6r9h29fl1nl2yym40g9vbp0ad12jp3b-gettext-1.0/lib/libintl.8.dylib' (code signature in <5223730D-B572-3121-BF96-B707F4AD329C> '/nix/store/n6r9h29fl1nl2yym40g9vbp0ad12jp3b-gettext-1.0/lib/libintl.8.dylib' not valid for use in process: mapping process and mapped file (non-platform) have different Team IDs), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/n6r9h29fl1nl2yym40g9vbp0ad12jp3b-gettext-1.0/lib/libintl.8.dylib' (no such file), '/nix/store/n6r9h29fl1nl2yym40g9vbp0ad12jp3b-gettext-1.0/lib/libintl.8.dylib' (code signature in <5223730D-B572-3121-BF96-B707F4AD329C> '/nix/store/n6r9h29fl1nl2yym40g9vbp0ad12jp3b-gettext-1.0/lib/libintl.8.dylib' not valid for use in process: mapping process and mapped file (non-platform) have different Team IDs)
