From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852au: fix build
Date: Mon, 26 May 2025 14:40:11 +0000
Message-ID: <410672.c2909971374@nixpkgs.nixlore.dev>
In-Reply-To: <410672@nixpkgs.nixlore.dev>
References: <410672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410672#issuecomment-2909971374
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes
- Add comment to patch's upstream PR
- Only build for x86_64 as it appears that it doesn't work on aarch64. 
- Mark as broken on hardened kernels which are older than 6.*
