From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia drivers can't be installed using pkgs.linuxPackages_testing
Date: Wed, 31 Jan 2024 17:36:44 +0000
Message-ID: <284275.c1919589149@nixpkgs.nixlore.dev>
In-Reply-To: <284275@nixpkgs.nixlore.dev>
References: <284275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284275#issuecomment-1919589149
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am tagging linux kernel maintainers since they now who are nvidia people as well and can tag them

No idea what you're trying to tell me here.

Not much we can do though I guess. Strictly speaking that's an issue with the nvidia module it seems: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/594
You'll probably want to use an older kernel until nvidia has sorted this out.

Also, for the future, please don't post screenshots for error logs, but copy the text into the issue.
