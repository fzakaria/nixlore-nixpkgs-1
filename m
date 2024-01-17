From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cosmic Terminal uses software rendering as opposied to GPU rendering
Date: Wed, 17 Jan 2024 22:33:05 +0000
Message-ID: <281423.c1897178697@nixpkgs.nixlore.dev>
In-Reply-To: <281423@nixpkgs.nixlore.dev>
References: <281423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281423#issuecomment-1897178697
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the software rendering is super slow, much slower than I would imagine but it's a fallback for a reason. But it definitely could be improved I think since terminals that solely rely on software are much faster e.g. st, foot, xterm, urxvt, libvte(?), etc. I could see it being a issue in VMs perhaps, might not be worth fixing though depends if you intent to support these setups
