From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio{,-server}: 2024.12.1+563 -> 2025.05.0+496
Date: Mon, 12 May 2025 22:39:10 +0000
Message-ID: <405315.c2874357855@nixpkgs.nixlore.dev>
In-Reply-To: <405315@nixpkgs.nixlore.dev>
References: <405315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405315#issuecomment-2874357855
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I just disabled the rstudio-server build on darwin. One guy upstream said that only the electron app is supposed to be built on darwin anyways.

(Btw I tested the older version's rstudio-server (which still built), and it is very broken (many paths are wrong) in the rstudio-server launch script)
