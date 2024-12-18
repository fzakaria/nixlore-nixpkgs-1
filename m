From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: clean up and refactor
Date: Wed, 18 Dec 2024 23:20:49 +0000
Message-ID: <357034.c2552450805@nixpkgs.nixlore.dev>
In-Reply-To: <357034@nixpkgs.nixlore.dev>
References: <357034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357034#issuecomment-2552450805
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out rstudioWrapper expected the empty `$out/share` directory of rstudio-server (which I removed during the refactor) to exist. Now only the non-server version symlinks the share directory.
Fixed and rebased on latest master
