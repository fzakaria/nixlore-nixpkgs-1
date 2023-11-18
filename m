From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: allow for bootspec-less generations
Date: Sat, 18 Nov 2023 17:23:58 +0000
Message-ID: <267985.c1817576098@nixpkgs.nixlore.dev>
In-Reply-To: <267985@nixpkgs.nixlore.dev>
References: <267985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267985#issuecomment-1817576098
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reverted after my error in https://github.com/NixOS/nixpkgs/issues/268313 to inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.05"; and the systemd-boot issue is gone
