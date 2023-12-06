From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: RAID devices don't appear in stage 1, boot failure
Date: Wed, 06 Dec 2023 06:06:46 +0000
Message-ID: <272393.c1842153871@nixpkgs.nixlore.dev>
In-Reply-To: <272393@nixpkgs.nixlore.dev>
References: <272393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272393#issuecomment-1842153871
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mdadm shouldn't be necessary to assemble the RAID devices.

Can you post the output of `cat /proc/mdstat` and `find /dev/disk`?
