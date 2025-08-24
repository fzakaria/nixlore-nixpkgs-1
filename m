From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Sun, 24 Aug 2025 05:27:53 +0000
Message-ID: <403580.c3217816477@nixpkgs.nixlore.dev>
In-Reply-To: <403580@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#issuecomment-3217816477
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that I did not list rl_custom_function in fzf-tab-completion's buildInputs since it is only required to enable fzf-tab-completion in /etc/environment, ~/.bash_profile, etc. See [here](https://github.com/lincheney/fzf-tab-completion?rgh-link-date=2025-05-02T08%3A26%3A18Z#readline) for more information.

For things like this which require changing os level config we can add a `programs.fzf-tab-completion.enable` nixos module. (and home-manager program for those who don't want it in the nixos system level config)

Of course this can be done after this pr gets merged but if we do it now, we can see whether this pr meets the requirement to support a programs.fzf-tab-completion.
