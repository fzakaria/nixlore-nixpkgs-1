From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_latest.broadcom_sta
Date: Wed, 27 Nov 2024 02:51:09 +0000
Message-ID: <359375.c2502575014@nixpkgs.nixlore.dev>
In-Reply-To: <359375@nixpkgs.nixlore.dev>
References: <359375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359375#issuecomment-2502575014
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to https://github.com/torvalds/linux/commit/5f60d5f6bbc1. I am currently playing around with patches from other distros, such as [this one from Manjaro](https://gitlab.manjaro.org/packages/extra/broadcom-wl-dkms/-/blob/master/017-linux612.patch?ref_type=heads). Will open a pull request once I get 6.12 working on my MacBook 😄
