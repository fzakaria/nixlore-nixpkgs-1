From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asusctl: Unknown interface 'org.asuslinux.Platform, possibly mismatching version of asusd service
Date: Sun, 02 Jun 2024 07:41:26 +0000
Message-ID: <316538.c2143736105@nixpkgs.nixlore.dev>
In-Reply-To: <316538@nixpkgs.nixlore.dev>
References: <316538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316538#issuecomment-2143736105
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to set `services.asusd.package = pkgsUnstable.asusctl` or something like that.
