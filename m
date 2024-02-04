From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.systemd-manager outdated and crashes in Gnome 45.2 Wayland
Date: Sun, 04 Feb 2024 19:18:58 +0000
Message-ID: <279638.c1925887254@nixpkgs.nixlore.dev>
In-Reply-To: <279638@nixpkgs.nixlore.dev>
References: <279638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279638#issuecomment-1925887254
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked and #282143 plus the superseding #285869 still contain version 14. The author notes on the [extension page](https://extensions.gnome.org/extension/4174/systemd-manager/) that they will no longer be publishing to that site, and indeed the latest version available for download there is still 14. So the metadata for that extension may need to be manually overridden in nixpkgs since it is not going to get the latest from extensions.gnome.org via the automated update process.
