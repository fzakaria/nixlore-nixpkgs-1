From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: 3.3.5 -> 3.3.6
Date: Thu, 02 May 2024 19:12:30 +0000
Message-ID: <308334.c2091337010@nixpkgs.nixlore.dev>
In-Reply-To: <308334@nixpkgs.nixlore.dev>
References: <308334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308334#issuecomment-2091337010
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 package built:
youtube-music

Result of `nixpkgs-review pr 308334` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- youtube-music

It starts ok, apart from some updater errors. Probably expected?
```
❯ youtube-music
[YTMusic] i18n loaded
[YTMusic] Loading all plugins
[YTMusic] Plugin adblocker::backend executed at 0.08ms
[YTMusic] Plugin "adblocker::menu" loaded
[YTMusic] Plugin "adblocker::menu" loaded
[69480:0502/211317.189829:ERROR:platform_util_mac.mm(282)] Unable to set login item: Failed to register the login item
Checking for update
Error: Error: ENOENT: no such file or directory, open '/nix/store/vqlhjmc6dqi7i08ni51frypgm9rsdc0r-youtube-music-3.3.6/Applications/YouTube Music.app/Contents/Resources/app-update.yml'
[Error: ENOENT: no such file or directory, open '/nix/store/vqlhjmc6dqi7i08ni51frypgm9rsdc0r-youtube-music-3.3.6/Applications/YouTube Music.app/Contents/Resources/app-update.yml'] {
  errno: -2,
  code: 'ENOENT',
  syscall: 'open',
  path: '/nix/store/vqlhjmc6dqi7i08ni51frypgm9rsdc0r-youtube-music-3.3.6/Applications/YouTube Music.app/Contents/Resources/app-update.yml'
}
```
