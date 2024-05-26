From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Gnome Extension - OpenWeather Refined
Date: Sun, 26 May 2024 02:31:59 +0000
Message-ID: <310277.c2132007501@nixpkgs.nixlore.dev>
In-Reply-To: <310277@nixpkgs.nixlore.dev>
References: <310277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310277#issuecomment-2132007501
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the both extensions have the different shell versions, it is not added in collisions.json
https://github.com/NixOS/nixpkgs/blob/3ca6b7c778517decbe230df641846b0b816b21da/pkgs/desktops/gnome/extensions/update-extensions.py#L304-L314

~I think only extensions for the current shell version should go to `gnomeExtensions`..~ https://github.com/NixOS/nixpkgs/issues/274579#issuecomment-1858806396
