From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pik: init at 0.9.0
Date: Sun, 03 Nov 2024 19:07:52 +0000
Message-ID: <350269.c2453543937@nixpkgs.nixlore.dev>
In-Reply-To: <350269@nixpkgs.nixlore.dev>
References: <350269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350269#issuecomment-2453543937
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Mac build fails with:
> 
> ```
> note: ld: framework not found IOKit
> note: ld: library not found for -lobjc
> ```
> 
> Could you fix it or mark meta.platforms = linux?

I'll try to fix during the week, as I'm now trying the MacOS platform at work (with Nix obviously)
