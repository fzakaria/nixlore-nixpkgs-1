From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: map kernel make flags to what zfs expects
Date: Thu, 28 Aug 2025 06:25:39 +0000
Message-ID: <408433.c3232093188@nixpkgs.nixlore.dev>
In-Reply-To: <408433@nixpkgs.nixlore.dev>
References: <408433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408433#issuecomment-3232093188
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is HOSTCC used for when building ZFS?  I cross compiled linuxPackages.zfs_unstable with HOSTC=false in makeFlags, and it worked, so to me it seems like it doesn't do anything for ZFS…
