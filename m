From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple libXNVCtrl in system after update
Date: Wed, 12 Jun 2024 05:56:41 +0000
Message-ID: <319167.c2162163973@nixpkgs.nixlore.dev>
In-Reply-To: <319167@nixpkgs.nixlore.dev>
References: <319167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319167#issuecomment-2162163973
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This really should have been pinged only @NixOS/cuda-maintainers. One of the people pinged was only involved with #318092 because it touched MangoHUD, and is not a maintainer of nvidia packages.

Oh, I just pinged everyone who participate in pull request. My apologizes.
I'm using mangohud from Home-manager module.

If I'm using flake.lock from 5 days ago, nh ( nix helper ) show on rebuild:
```shell
[U.]  #068  libXNVCtrl                              390.157, 550.90.07 -> 555.42.02
```
