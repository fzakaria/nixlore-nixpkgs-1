From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goldwarden: desktop file missing icon
Date: Wed, 02 Oct 2024 15:51:39 +0000
Message-ID: <345901.c2389026107@nixpkgs.nixlore.dev>
In-Reply-To: <345901@nixpkgs.nixlore.dev>
References: <345901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345901#issuecomment-2389026107
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [desktop file](https://github.com/quexten/goldwarden/blob/main/gui/com.quexten.Goldwarden.desktop) we install specifies `Icon=com.quexten.Goldwarden`, but the actual icon is installed at `$out/share/icons/hicolor/scalable/apps/goldwarden.svg`. It seems that the icon isn't being recognized because the icon name in the desktop file doesn't match the name of the installed icon file.
