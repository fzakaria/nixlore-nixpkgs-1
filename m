From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antares: 0.7.28 -> 0.7.29
Date: Sat, 19 Oct 2024 17:03:42 +0000
Message-ID: <349806.rc1807429443@nixpkgs.nixlore.dev>
In-Reply-To: <349806@nixpkgs.nixlore.dev>
References: <349806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349806#discussion_r1807429443
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antares/desktop.patch b/pkgs/by-name/an/antares/desktop.patch

At this point I would just use `makeDesktopItem` to create the desktop file and use `copyDesktopItems` hook to copy it automatically.

Docs are here: https://noogle.dev/f/pkgs/makeDesktopItem
An example: https://github.com/NixOS/nixpkgs/blob/746cf3d0e76c1bc57d4be5e1397b07fabad54bf6/pkgs/games/nexuiz/default.nix#L76-L85
