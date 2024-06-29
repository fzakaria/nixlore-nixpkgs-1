From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use zig from buildPackages
Date: Sat, 29 Jun 2024 17:32:22 +0000
Message-ID: <323395.c2198270483@nixpkgs.nixlore.dev>
In-Reply-To: <323395@nixpkgs.nixlore.dev>
References: <323395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323395#issuecomment-2198270483
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this doesn't fully fix cross compilation due to zig hook not setting target platform in build flags. Still a correct step towards that goal.
