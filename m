From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kopia-ui: APPIMAGE env is not defined, current application is not an AppImage
Date: Sun, 13 Apr 2025 15:22:28 +0000
Message-ID: <398299.c2799995244@nixpkgs.nixlore.dev>
In-Reply-To: <398299@nixpkgs.nixlore.dev>
References: <398299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398299#issuecomment-2799995244
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kopia UI launches to tray by default. I assume this does not happen when using sudo for some reason, as just using `--no-sandbox` without sudo changes nothing.

`APPIMAGE env is not defined, current application is not an AppImage` is a warning from what I can tell - I get the error but it still adds the tray icon.

Launching via desktop manager also launches to tray, and the official .desktop file uses no args, so I assume that's the intended method
