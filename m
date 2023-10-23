From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/systemd-boot: Avoid remote mypy executions"
Date: Mon, 23 Oct 2023 06:33:27 +0000
Message-ID: <262850.c1774518672@nixpkgs.nixlore.dev>
In-Reply-To: <262850@nixpkgs.nixlore.dev>
References: <262850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262850#issuecomment-1774518672
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's revert it for now.  After more discussion about consequences it could be considered again, in a modified PR which at least won't block the channel.
