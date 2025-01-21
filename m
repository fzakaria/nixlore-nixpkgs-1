From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Tue, 21 Jan 2025 14:33:07 +0000
Message-ID: <368739.c2604899855@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2604899855
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BtrFS is a complicated thing. It uses copy on write, and it also creates block groups then picks into which one to put a needed extent, creating new and exciting free space fragmentation possibilities. https://btrfs.readthedocs.io/en/latest/ tries to describe the things on multiple level of details if you wish.
