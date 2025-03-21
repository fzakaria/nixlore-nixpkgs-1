From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.azure-ai-vision-imageanalysis: fix meta attributes
Date: Fri, 21 Mar 2025 22:37:39 +0000
Message-ID: <391959.c2744604707@nixpkgs.nixlore.dev>
In-Reply-To: <391959@nixpkgs.nixlore.dev>
References: <391959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391959#issuecomment-2744604707
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `src.rev` could be replaced with `src.tag`, and while at it, might as well cherry-pick the version update.

The version upgrade seems wrong, the python package version is still `1.0.3b` (see `_version.py`)
