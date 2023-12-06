From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: enable image support
Date: Wed, 06 Dec 2023 15:00:05 +0000
Message-ID: <272441.c1843062705@nixpkgs.nixlore.dev>
In-Reply-To: <272441@nixpkgs.nixlore.dev>
References: <272441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272441#issuecomment-1843062705
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to point it out; test should be done in terminal emulators that support sixel (xterm, konsole, iTerm2, wezterm and so forth) and because kitty doesn't support sixel but instead uses its own protocol for images already work for kitty users. Also without this PR (:
