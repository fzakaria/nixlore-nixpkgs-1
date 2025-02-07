From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Fri, 07 Feb 2025 20:57:53 +0000
Message-ID: <378580.c2644114894@nixpkgs.nixlore.dev>
In-Reply-To: <378580@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#issuecomment-2644114894
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do we still build any amazon images in hydra? We should disable them there.
> 
> Yes and currently the https://github.com/nixos/amis repo depends on that. We can switch over now that Github Actions supports ARM though. I just haven't found the time yet.

I suggest to remove `amazonImageZfs` together with that, then.
