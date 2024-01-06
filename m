From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.PortMidi: fix ALSA plugins load path
Date: Sat, 06 Jan 2024 00:10:53 +0000
Message-ID: <273955.c1879441802@nixpkgs.nixlore.dev>
In-Reply-To: <273955@nixpkgs.nixlore.dev>
References: <273955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273955#issuecomment-1879441802
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thx!
> 
> Sorry for the delay.

No hurry. I have actually been working on a fix which I would regard as superior because it can be applied similarly no matter whether it's an executable or a shared object that uses ALSA and expects plugins to be loadable: https://github.com/NixOS/nixpkgs/pull/279041
