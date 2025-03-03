From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-desktop: init at 1.7.10
Date: Mon, 03 Mar 2025 08:19:26 +0000
Message-ID: <386162.c2693591689@nixpkgs.nixlore.dev>
In-Reply-To: <386162@nixpkgs.nixlore.dev>
References: <386162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386162#issuecomment-2693591689
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-  `[...] Encryption is not available`

   Also happens in AppImage. It causes the password to be prompted on every start, which it should be saved on supported platforms (the ente-desktop source code mentions only Mac OS, but the Electron API it uses should also work with gnome-keyring, possibly an electron packaging bug).

- `strict mode: missing type "object" for keyword "properties" at "#/properties/windowBounds" (strictTypes)`

   Also happens in AppImage, I think we can ignore it

- `[error] Failed to check for updates`

   I don't think it is a problem since we will provide updates via Nix
