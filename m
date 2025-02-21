From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Fri, 21 Feb 2025 22:13:09 +0000
Message-ID: <362637.c2675713242@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2675713242
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Visual mode also doesn't seem to work on x86_64-darwin (same Error Error message)

(it says rmarkdown is not installed, but that also happens on linux, so I don't think that's the problem)

I believe the problem is the pandoc path is not correct
