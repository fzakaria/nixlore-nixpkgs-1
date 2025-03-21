From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.azure-ai-vision-imageanalysis: fix meta attributes
Date: Fri, 21 Mar 2025 22:32:37 +0000
Message-ID: <391959.r2707462892@nixpkgs.nixlore.dev>
In-Reply-To: <391959@nixpkgs.nixlore.dev>
References: <391959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391959#pullrequestreview-2707462892
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`src.rev` could be replaced with `src.tag`, and while at it, might as well cherry-pick the version update.
