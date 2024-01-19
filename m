From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: fix darwin build
Date: Fri, 19 Jan 2024 06:23:38 +0000
Message-ID: <280559.c1899835079@nixpkgs.nixlore.dev>
In-Reply-To: <280559@nixpkgs.nixlore.dev>
References: <280559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280559#issuecomment-1899835079
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qt6.qtwebengine` fails to build on master on both darwin platforms, probably `libxml2` from Nixpkgs is incompatible with the Apple SDK, or it's just not used there? I'll have a look, but it's going to take a long time.
