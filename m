From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq 0.10.3 does not launch
Date: Sat, 20 Jan 2024 21:54:26 +0000
Message-ID: <281531.c1902273867@nixpkgs.nixlore.dev>
In-Reply-To: <281531@nixpkgs.nixlore.dev>
References: <281531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281531#issuecomment-1902273867
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a new version in master. You can test with:

`nix-shell -p logseq -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz`

Please also test the official AppImage from https://logseq.com/downloads

`appimage-run Logseq-linux-x64-0.10.5.AppImage`

If it's an issue with the official AppImage as well, report also upstream (if no report exist).
