From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: don't silently ignore label when device is set
Date: Fri, 06 Dec 2024 13:31:01 +0000
Message-ID: <361418.c2523263074@nixpkgs.nixlore.dev>
In-Reply-To: <361418@nixpkgs.nixlore.dev>
References: <361418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361418#issuecomment-2523263074
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah sure, I think an assertion is probably the way to go here, because `mkDefault` would probably get us the silent overriding behaviour again.
