From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg session fails to launch, probably due to mesa 24.2.1 -> 24.2.2 update
Date: Wed, 18 Sep 2024 18:06:30 +0000
Message-ID: <342763.c2359104861@nixpkgs.nixlore.dev>
In-Reply-To: <342763@nixpkgs.nixlore.dev>
References: <342763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342763#issuecomment-2359104861
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable `xserver.videoDrivers = ["intel"]`.
