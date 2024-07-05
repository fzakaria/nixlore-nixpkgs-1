From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_joplin-desktop_2.14.17_=E2=86=92_3.0.12?=
Date: Fri, 05 Jul 2024 04:10:42 +0000
Message-ID: <324396.c2210095752@nixpkgs.nixlore.dev>
In-Reply-To: <324396@nixpkgs.nixlore.dev>
References: <324396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324396#issuecomment-2210095752
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Android app got updated, and now I cannot sync with desktop app until updated too. Sadness.

Same for iOS app, as a temporary workaround I'm using the appimage w/ the `appimage-run` package until an update gets merged.

```sh
curl -LO "https://github.com/laurent22/joplin/releases/download/v3.0.12/Joplin-3.0.12.AppImage"
appimage-run Joplin-3.0.12.appimage
```
