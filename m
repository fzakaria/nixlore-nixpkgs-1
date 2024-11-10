From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Sun, 10 Nov 2024 20:15:28 +0000
Message-ID: <272838.c2466900930@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2466900930
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * python311Packages.shimmy
> 
> These confuse me a bit. AFAICS, `python3Packages.shimmy` does not depend on `python3Packages.tensorflow` or `python3Packages.keras` (the packages being touched by this PR), so I'm not sure what I could do about it. Am I missing something here?

I could also build it here on with this PR merged.
