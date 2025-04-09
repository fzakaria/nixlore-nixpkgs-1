From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: aarch64-linux build dependency on ffmpeg fails
Date: Wed, 09 Apr 2025 22:32:51 +0000
Message-ID: <397277.c2791126086@nixpkgs.nixlore.dev>
In-Reply-To: <397277@nixpkgs.nixlore.dev>
References: <397277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397277#issuecomment-2791126086
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the [`vivaldi-ffmpeg-codecs` derivation](https://github.com/NixOS/nixpkgs/blame/nixos-unstable/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix#L30) hasn't been updated recently. (latest changes: 10 months, 2 years). 

These codecs are available for arm64. It should be a matter of adding and selecting the proper sources to make this work again. This would solve your problem.
