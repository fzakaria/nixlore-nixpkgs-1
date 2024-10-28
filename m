From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: add qtimageformats to the requiredPackages
Date: Mon, 28 Oct 2024 15:30:02 +0000
Message-ID: <306227.c2441916338@nixpkgs.nixlore.dev>
In-Reply-To: <306227@nixpkgs.nixlore.dev>
References: <306227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306227#issuecomment-2441916338
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to replicate this as a fix on my machine. By default, I am able to open WEBP images in Gwenview but not AVIF. I tried adding both `kdePackages.kimageformats` and `kdePackages.qtimageformats` to `environment.systemPackages`, but this did not change.

I also see that Gwenview is already compiled with `qtimageformats`
https://github.com/NixOS/nixpkgs/blob/18536bf04cd71abd345f9579158841376fdd0c5a/pkgs/kde/gear/gwenview/default.nix#L18-L22
