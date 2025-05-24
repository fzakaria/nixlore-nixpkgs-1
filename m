From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 24 May 2025 11:06:09 +0000
Message-ID: <392804.c2906774474@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#issuecomment-2906774474
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor Thanks for reporting, but this looks like a bug in `nixpkgs-review` to me. `nixpkgs-review-gha` only combines (and extends) the outputs of `nixpkgs-review` but it doesn't modify it. [Here](https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15225871009/job/42827822211#step:7:22282) `nixpkgs-review` reports that all packages have been built successfully, so I guess this could be a bug in the `--package` option you are using.
