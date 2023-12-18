From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: RAID devices don't appear in stage 1, boot failure
Date: Mon, 18 Dec 2023 18:07:44 +0000
Message-ID: <272393.c1861223469@nixpkgs.nixlore.dev>
In-Reply-To: <272393@nixpkgs.nixlore.dev>
References: <272393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272393#issuecomment-1861223469
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I made some changes to the `mdadm.conf` file and updated to the latest commit on `nixos-23.11` and the machine in question booted without any problems, mounting the arrays correctly.  It's not clear to me why it's working now, but it is.

Thanks everyone.
