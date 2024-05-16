From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openvpn.servers.<name>.authUserPass should allow paths
Date: Thu, 16 May 2024 20:16:40 +0000
Message-ID: <312283.c2116104430@nixpkgs.nixlore.dev>
In-Reply-To: <312283@nixpkgs.nixlore.dev>
References: <312283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312283#issuecomment-2116104430
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sub-issue as you can see above. openvpn doesn't use update-systemd-resolved when `updateResolvConf` is used. Which I think is default in nixos, or at least very common.
