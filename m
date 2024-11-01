From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] NixOS `apply` script
Date: Fri, 01 Nov 2024 23:59:41 +0000
Message-ID: <344407.c2452734619@nixpkgs.nixlore.dev>
In-Reply-To: <344407@nixpkgs.nixlore.dev>
References: <344407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344407#issuecomment-2452734619
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken `nixos-rebuild switch` so that it no longer updates the profile, which has bad consequences including not updating the systemd-boot menu with new generations.

Considering this is a significant change to a critical nixos component, this probably shouldn't have been merged during 24.11 feature freeze.
