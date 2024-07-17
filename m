From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_7: fix darwin build
Date: Wed, 17 Jul 2024 23:17:42 +0000
Message-ID: <322724.c2234633449@nixpkgs.nixlore.dev>
In-Reply-To: <322724@nixpkgs.nixlore.dev>
References: <322724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322724#issuecomment-2234633449
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue on ffmpeg_7-full on Darwin has something to do with ffmpeg not finding libquirc.
