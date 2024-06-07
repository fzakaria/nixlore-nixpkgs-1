From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urh package unable to be installed with uhd support
Date: Fri, 07 Jun 2024 13:56:19 +0000
Message-ID: <317649.c2154900218@nixpkgs.nixlore.dev>
In-Reply-To: <317649@nixpkgs.nixlore.dev>
References: <317649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317649#issuecomment-2154900218
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes - this was user error =(.

(Apologies - I am quite new to Nix, so I didn't realise that the override line itself also installs `urh`. I had perhaps naively assumed you'd need to define urh fine, then the override. For context, the original helpful suggestion [here](https://www.reddit.com/r/NixOS/comments/1d99m36/how_do_you_enable_optional_featuresdependencies/), but the misuse was mea culpa).
