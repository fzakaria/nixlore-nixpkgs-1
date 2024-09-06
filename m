From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender segmentation fault with Nvidia card (regression)
Date: Fri, 06 Sep 2024 13:55:35 +0000
Message-ID: <340080.c2334114989@nixpkgs.nixlore.dev>
In-Reply-To: <340080@nixpkgs.nixlore.dev>
References: <340080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340080#issuecomment-2334114989
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I think `wayland-scanner` should go to `nativeBuildInputs` BTW. I tested it locally and it fixes the issue
