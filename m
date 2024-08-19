From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.0.6 -> 10.0.8
Date: Mon, 19 Aug 2024 11:12:17 +0000
Message-ID: <314299.c2296319146@nixpkgs.nixlore.dev>
In-Reply-To: <314299@nixpkgs.nixlore.dev>
References: <314299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314299#issuecomment-2296319146
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting upstream commits in the same way blames
https://github.com/NetworkConfiguration/dhcpcd/commit/8dc7f72c63f1a4ba50e5b3c42c85f42f34f41fbf
and it's still broken on their current master.
