From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: avoid dashes in specialisation names
Date: Tue, 13 Aug 2024 15:58:38 +0000
Message-ID: <334379.c2286598564@nixpkgs.nixlore.dev>
In-Reply-To: <334379@nixpkgs.nixlore.dev>
References: <334379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334379#issuecomment-2286598564
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could replace the dashes by `\x2d` like systemd does for paths.
