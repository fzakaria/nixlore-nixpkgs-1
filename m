From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3PackagesWithNumpy2: init
Date: Thu, 05 Sep 2024 03:49:36 +0000
Message-ID: <339657.c2330540398@nixpkgs.nixlore.dev>
In-Reply-To: <339657@nixpkgs.nixlore.dev>
References: <339657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339657#issuecomment-2330540398
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there a lot of expected breakages from the Numpy 2 upgrade? In that case this package set might also be a great to have so that breakages can be seen on Hydra. People depending  on Numpy 2 would be incentivised to use it and submit fixes for breakages.
