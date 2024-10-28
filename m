From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: add qtimageformats to the requiredPackages
Date: Mon, 28 Oct 2024 17:33:19 +0000
Message-ID: <306227.c2442213767@nixpkgs.nixlore.dev>
In-Reply-To: <306227@nixpkgs.nixlore.dev>
References: <306227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306227#issuecomment-2442213767
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unable to replicate this as a fix on my machine. By default, I am able to open WEBP images in Gwenview but not AVIF. I tried adding both `kdePackages.kimageformats` and `kdePackages.qtimageformats` to `environment.systemPackages`, but this did not change.
> 
> I also see that Gwenview is already compiled with `qtimageformats`
> 
> https://github.com/NixOS/nixpkgs/blob/18536bf04cd71abd345f9579158841376fdd0c5a/pkgs/kde/gear/gwenview/default.nix#L18-L22

The fix from this PR is currently broken due to https://bugreports.qt.io/browse/QTBUG-130109

The PR with the QTBUG fix is merged into staging-next https://github.com/NixOS/nixpkgs/pull/349457
