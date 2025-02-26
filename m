From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vpn-sclice: Doesn't work on darwin without distutils
Date: Wed, 26 Feb 2025 17:33:47 +0000
Message-ID: <385323.c2685745967@nixpkgs.nixlore.dev>
In-Reply-To: <385323@nixpkgs.nixlore.dev>
References: <385323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385323#issuecomment-2685745967
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the problem, I would be very surprised if this is not also broken for linux users that use a new enough python3, which should be at least everyone on 24.11, as that is using python 3.12.
