From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yazi: replace optional svg dependency
Date: Tue, 08 Apr 2025 15:59:12 +0000
Message-ID: <397148.c2786929312@nixpkgs.nixlore.dev>
In-Reply-To: <397148@nixpkgs.nixlore.dev>
References: <397148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397148#issuecomment-2786929312
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> imagemagick should be reserved for processing images in other formats

Yeah, looks like magick is still used https://github.com/sxyazi/yazi/blob/99ea3b74c4260a724b43af812df0f68ef59395b7/yazi-config/preset/yazi-default.toml#L101 and https://github.com/sxyazi/yazi/blob/99ea3b74c4260a724b43af812df0f68ef59395b7/yazi-plugin/preset/plugins/magick.lua#L50
