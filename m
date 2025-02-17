From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Mon, 17 Feb 2025 20:47:52 +0000
Message-ID: <362637.c2664051028@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2664051028
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the version of electron used, `electron_32`, will be EOL in about 3 weeks, so ideally I should figure out a way to use `electron_33` and above.

Note: `electron_28` is used by upstream in the current version of the package, and their master branch uses `electron_31`.
