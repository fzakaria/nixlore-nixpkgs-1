From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: use vendored colloid-gtk-theme
Date: Thu, 20 Jun 2024 16:54:45 +0000
Message-ID: <321293.c2181141466@nixpkgs.nixlore.dev>
In-Reply-To: <321293@nixpkgs.nixlore.dev>
References: <321293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321293#issuecomment-2181141466
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're going through with this PR, after how long do we deprecate it? I assume development will only take place in Colloid from now on.

I'd prefer not to remove it for the foreseeable future since catppuccin/gtk though dead still supports catppuccin better than colloid since it supports the full 4 themes and all accents, as well as an OLED tweak, none of which colloid does.

Though catppuccin-gtk should be removed at some point...
