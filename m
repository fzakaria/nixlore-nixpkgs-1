From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sat, 01 Mar 2025 03:32:48 +0000
Message-ID: <381224.rc1976259505@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976259505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-fedora-bin/package.nix b/pkgs/by-name/li/libguestfs-appliance-fedora-bin/package.nix

Drop the -bin suffix. There is no none bin package and we meta.sourceProvenance to reflect that. We should set those for both appliances.
