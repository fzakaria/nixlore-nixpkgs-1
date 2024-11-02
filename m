From: "amnnku" <amnnku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] NixOS `apply` script
Date: Sat, 02 Nov 2024 10:02:21 +0000
Message-ID: <344407.c2452941049@nixpkgs.nixlore.dev>
In-Reply-To: <344407@nixpkgs.nixlore.dev>
References: <344407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344407#issuecomment-2452941049
X-GitHub-Login: amnnku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has broken `nixos-rebuild switch` so that it no longer updates the profile, which has bad consequences including not updating the systemd-boot menu with new generations.
> 
> Considering this is a significant change to a critical nixos component, this probably shouldn't have been merged during 24.11 feature freeze.

:-( is there a current workaround anyone has found? Been driving me mad the last day or so trying to figure out what I'd done wrong :)

Edit: Oh I see this has been reverted, thx.
