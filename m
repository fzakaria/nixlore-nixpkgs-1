From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: split pgo profile generation into separate drv
Date: Wed, 24 Jan 2024 23:45:35 +0000
Message-ID: <283585.c1909109959@nixpkgs.nixlore.dev>
In-Reply-To: <283585@nixpkgs.nixlore.dev>
References: <283585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283585#issuecomment-1909109959
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can delete everything from the intermediate derivation except the profile data, if that helps.

I would say splitting it up does make things less complex. Doing a whole build in preConfigurePhrase definitely looks ungainly
