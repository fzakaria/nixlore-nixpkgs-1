From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build with most recent boost
Date: Fri, 07 Feb 2025 15:25:02 +0000
Message-ID: <377161.c2643240858@nixpkgs.nixlore.dev>
In-Reply-To: <377161@nixpkgs.nixlore.dev>
References: <377161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377161#issuecomment-2643240858
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch fixes issues with boost 1.86. The build currently fails due to deprecations in 1.87, hence the need to pin to 1.86 for the time being.
