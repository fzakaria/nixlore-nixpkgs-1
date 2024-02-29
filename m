From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: add setup hook script to unpack DMG files
Date: Thu, 29 Feb 2024 09:30:33 +0000
Message-ID: <289900.c1970743420@nixpkgs.nixlore.dev>
In-Reply-To: <289900@nixpkgs.nixlore.dev>
References: <289900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289900#issuecomment-1970743420
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if 7zz is in nativeBuildInputs and if the src is a dmg it has 7zz attempt to unpack it, no need for manually specifying an unpack phase?
