From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashgbx: init at 3.37
Date: Wed, 01 May 2024 07:59:46 +0000
Message-ID: <291763.c2088116737@nixpkgs.nixlore.dev>
In-Reply-To: <291763@nixpkgs.nixlore.dev>
References: <291763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291763#issuecomment-2088116737
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. I have addressed the comments.

I am not fully familiar with the nuances between the different `*Inputs` for a nix packages, but without `setuptools` also in `propagatedBuildInputs`, I only got the CLI version of the application instead of the GUI version on aarch64-darwin, so it seems the package has a run-time dependency on `setuptools`.
