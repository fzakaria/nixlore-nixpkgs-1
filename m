From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry is missing `zenity` dependency
Date: Wed, 07 Aug 2024 08:44:21 +0000
Message-ID: <332831.c2272945218@nixpkgs.nixlore.dev>
In-Reply-To: <332831@nixpkgs.nixlore.dev>
References: <332831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332831#issuecomment-2272945218
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fortunately `zenity` is optional, so at least it wasn't totally broken, it just didn't use system dialogs

>     zenity not found, using non-native file dialog. Consider installing `zenity` for native file dialogs.

![2024-08-07T10:32:02,792805202+02:00](https://github.com/user-attachments/assets/34d873f5-4111-4a33-b2ca-7ad7e29c7c9c)
