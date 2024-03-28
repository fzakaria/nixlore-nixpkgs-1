From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Thu, 28 Mar 2024 05:48:45 +0000
Message-ID: <299578.rc1542347310@nixpkgs.nixlore.dev>
In-Reply-To: <299578.r1965217985@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev> <299578.r1965217985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1542347310
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cuda-formatted.yml b/.github/workflows/check-cuda-formatted.yml

The only thing is that I wouldn't want people to add additional GitHub workflows for each part that starts using the unstable format, so instead I'd say let's not imply that the GitHub action is specific to CUDA, and instead name it something generic like `check-nix-formatting.yml`

Also please add an explanatory comment in this file to say that it's not stable yet with a link to https://github.com/NixOS/rfcs/pull/166
