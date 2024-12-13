From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: do not auto-import pools marked noauto
Date: Fri, 13 Dec 2024 18:02:23 +0000
Message-ID: <352391.c2541980841@nixpkgs.nixlore.dev>
In-Reply-To: <352391@nixpkgs.nixlore.dev>
References: <352391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352391#issuecomment-2541980841
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I'm saying something wrong as I don't have time right now to test which commit exactly caused this, but I booted from master this morning (after updating before sleep without testing) and my pools in `boot.zfs.extraPools` didn't ask for passphrase during boot and didn't get mounted. Is this expected?

extraPools description is `Name or GUID of extra ZFS pools that you wish to import during boot.` and it's just a list, there's no space to mark anything there as "noauto" or something. 
zpools on list should just get imported or description should include extra steps
