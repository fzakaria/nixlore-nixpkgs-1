From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/amazon-init: userData script depends on multi-user.target but is also wanted by multi-user.target
Date: Tue, 13 May 2025 11:47:54 +0000
Message-ID: <406738.c2876190689@nixpkgs.nixlore.dev>
In-Reply-To: <406738@nixpkgs.nixlore.dev>
References: <406738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406738#issuecomment-2876190689
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp The `userData` script mounts a disk that is required for my service, so I want to run my service only after that disk is mounted.
It must happen in the `userData` script because the id of the disk comes from terraform.
