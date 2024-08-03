From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinytag: init at 1.10.1
Date: Sat, 03 Aug 2024 08:48:22 +0000
Message-ID: <331372.c2266643226@nixpkgs.nixlore.dev>
In-Reply-To: <331372@nixpkgs.nixlore.dev>
References: <331372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331372#issuecomment-2266643226
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python312Packages.tinytag

I recommend that the commit message starts with `python312Packages` so that ofborg can automatically start the build.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines

> Commit names of Python libraries should reflect that they are Python libraries, so write for example python311Packages.numpy: 1.11 -> 1.12. It is highly recommended to specify the current default version to enable automatic build by ofborg.
