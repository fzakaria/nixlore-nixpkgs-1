From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 18:05:02 +0000
Message-ID: <286176.c1925867225@nixpkgs.nixlore.dev>
In-Reply-To: <286176@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#issuecomment-1925867225
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the overlay kmod in the initrd and changed wantedBy of the fs from default.target to local-fs.target.
