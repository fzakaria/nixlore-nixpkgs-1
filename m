From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Sat, 24 Feb 2024 11:14:42 +0000
Message-ID: <278162.c1962330946@nixpkgs.nixlore.dev>
In-Reply-To: <278162@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#issuecomment-1962330946
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Author of #270095 here. I put the apt preparation commits along with mmdebstrap init in the same PR initially as a way to show that, running apt on NixOS is indeed a valid use case, even when it cannot be used to install packages.

For what is worth, I don't think you should read configuration from `$out/etc`. It feels very backward that every configuration now requires an overridden apt package. Just use `/etc` and manage it with a NixOS module, which is included in my original PR, seems more practical.

I still intended to get that one merged, as I too want to use this package for work purpose. I'm just not sure how to push it forward.
