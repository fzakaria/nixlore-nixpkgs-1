From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gekko: init at 1.0.6
Date: Wed, 15 Nov 2023 07:06:13 +0000
Message-ID: <267470.r1731359269@nixpkgs.nixlore.dev>
In-Reply-To: <267470@nixpkgs.nixlore.dev>
References: <267470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267470#pullrequestreview-1731359269
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't know much about Python in nixpkgs, but it looks like gekko would require numpy as dependency? https://github.com/BYU-PRISM/GEKKO/blob/master/setup.py#L89
Therefore I would have expected to find numpy in the list of `propagetedBuildInputs`. Is there some magic happening when fetching pypi?

Result of `nixpkgs-review pr 267470` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.gekko
- python310Packages.gekko.dist
- python311Packages.gekko
- python311Packages.gekko.dist
