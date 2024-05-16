From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Thu, 16 May 2024 23:49:10 +0000
Message-ID: <310701.rc1604186825@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1604186825
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwinput/default.nix b/pkgs/development/python-modules/pwinput/default.nix

Could you update the commit message from `pwinput: init at 1.3.0` to `python311Packages.pwinput: init at 1.3.0`?

> Commit names of Python libraries should reflect that they are Python libraries, so write for example python311Packages.numpy: 1.11 -> 1.12. It is highly recommended to specify the current default version to enable automatic build by ofborg.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
