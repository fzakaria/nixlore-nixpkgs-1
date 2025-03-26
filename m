From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: rename nvimSkipModule into nvimSkipModules
Date: Wed, 26 Mar 2025 12:39:58 +0000
Message-ID: <393379.c2754266262@nixpkgs.nixlore.dev>
In-Reply-To: <393379@nixpkgs.nixlore.dev>
References: <393379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393379#issuecomment-2754266262
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I wasn't aware of 'nix_warn'

I was thinking about `nixWarnLog` (added in past months) but this seems to depend on NIX_DEBUG and didn't print anything with the default level so I used an echo. I've done a test and it seems to print the warning fine but happy for someone to double check. 

I agree with mrcjkb. The fix is simple here so let's be a nice citizen and drop it after release.
