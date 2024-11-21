From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release Schedule for 24.11
Date: Thu, 21 Nov 2024 11:21:12 +0000
Message-ID: <339153.c2490848934@nixpkgs.nixlore.dev>
In-Reply-To: <339153@nixpkgs.nixlore.dev>
References: <339153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339153#issuecomment-2490848934
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the [nixos:release-24.05](https://hydra.nixos.org/jobset/nixos/release-24.05#tabs-configuration) jobset and the [nixos:release-24.11](https://hydra.nixos.org/jobset/nixos/release-24.11#tabs-configuration) jobset have a negative _check interval_ of -129600 (-36 hours). The check interval of the [nixos:release-24.05](https://hydra.nixos.org/jobset/nixos/release-24.05#tabs-configuration) jobset changed from 129600 to -129600 within the last day, while the [nixos:release-24.11](https://hydra.nixos.org/jobset/nixos/release-24.11#tabs-configuration) jobset had a negative check interval for a few days now. Jobsets of older releases still have a [positive](https://hydra.nixos.org/jobset/nixos/release-23.11#tabs-configuration) [value](https://hydra.nixos.org/jobset/nixos/release-23.05#tabs-configuration).

Do you think this is intentional? For five days, the `release-24.11` branch has not been evaluated.
