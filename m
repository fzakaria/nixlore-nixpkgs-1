From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rmsb: fix configure error
Date: Sun, 03 Mar 2024 15:32:15 +0000
Message-ID: <292916.c1975198573@nixpkgs.nixlore.dev>
In-Reply-To: <292916@nixpkgs.nixlore.dev>
References: <292916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292916#issuecomment-1975198573
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some reading, I concluded that it should be fixed upstream, and rstantools should be included in LinkingTo. In that case, it would become a "depend" in the generate-r-packages script, and we'd be fine. Let's see [what the package authors think](https://github.com/harrelfe/rmsb/issues/9).
