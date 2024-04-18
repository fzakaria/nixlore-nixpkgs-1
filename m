From: "nicegamer7" <nicegamer7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_i3bar-river_0.1.6_=E2=86=92_0.1.7?=
Date: Thu, 18 Apr 2024 13:26:39 +0000
Message-ID: <305043.c2063866924@nixpkgs.nixlore.dev>
In-Reply-To: <305043@nixpkgs.nixlore.dev>
References: <305043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305043#issuecomment-2063866924
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a couple days ago. The problem is that 0.1.7 makes use of a features introduced in Rust 1.77. NixOS isn't there yet, so I don't think this package can be updated just yet.
