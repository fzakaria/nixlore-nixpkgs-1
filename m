From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dependencies of initrd-fstab entries are ignored
Date: Thu, 08 Feb 2024 16:54:57 +0000
Message-ID: <276902.c1934541817@nixpkgs.nixlore.dev>
In-Reply-To: <276902@nixpkgs.nixlore.dev>
References: <276902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276902#issuecomment-1934541817
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My PR would only fix this for the systemd-stage-1 case, not for the scripted initrd.
