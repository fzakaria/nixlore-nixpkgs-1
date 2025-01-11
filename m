From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.nodejs`
Date: Sat, 11 Jan 2025 15:51:22 +0000
Message-ID: <372160.c2585309544@nixpkgs.nixlore.dev>
In-Reply-To: <372160@nixpkgs.nixlore.dev>
References: <372160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372160#issuecomment-2585309544
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kind of failure is probably due to the fs using 64 bit inodes (just a guess though)
