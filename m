From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgbm should be impure
Date: Thu, 23 Nov 2023 10:34:53 +0000
Message-ID: <269419.c1824164418@nixpkgs.nixlore.dev>
In-Reply-To: <269419@nixpkgs.nixlore.dev>
References: <269419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269419#issuecomment-1824164418
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, alternatively, we could make mesa pure but that might not be desirable because you couldn't run older applications on newer hardware that wasn't supported at the time then anymore. Arguably though, that isn't the case right now either.

Also note that this is in fact the case for _most_ applications, as libgbm is generally only used by compositors and things that need to deal with DMA-BUF (like browsers). Most things actually work fine without it.
