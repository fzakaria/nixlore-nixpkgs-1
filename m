From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix missing ipv6 support (again)
Date: Sun, 23 Jun 2024 18:02:51 +0000
Message-ID: <322012.c2185255676@nixpkgs.nixlore.dev>
In-Reply-To: <322012@nixpkgs.nixlore.dev>
References: <322012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322012#issuecomment-2185255676
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is rsync so deeply embedded that this needs to be merged into staging? Seems like it could benefit from a merge to master if it doesn't cause too many downstream rebuilds, although I can totally imagine 70% of nixpkgs indirectly depending on rsync 😂
