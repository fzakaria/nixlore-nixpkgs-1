From: "DocBrown101" <DocBrown101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_furmark_2.3.0.0_=E2=86=92_2.7.0.0?=
Date: Sat, 17 Jan 2026 08:28:44 +0000
Message-ID: <391384.c3762901761@nixpkgs.nixlore.dev>
In-Reply-To: <391384@nixpkgs.nixlore.dev>
References: <391384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391384#issuecomment-3762901761
X-GitHub-Login: DocBrown101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick update: with the following command, you can start Furmark directly without the settings GUI. I don't understand why the buttons don't work.

```sh
furmark --demo furmark-gl --width 1280 --height 720 --disable-traces
```
