From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk: cannot create afp files
Date: Sun, 30 Mar 2025 07:50:14 +0000
Message-ID: <389617.c2764435456@nixpkgs.nixlore.dev>
In-Reply-To: <389617@nixpkgs.nixlore.dev>
References: <389617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389617#issuecomment-2764435456
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it's not that simple. netatalk's state seems to be present under `/var/lib/netatalk`, including `afp_voluuid.conf`. But somehow the module/service looks for it elsewhere. I wonder what changed, since all of this used to work. Sigh...
