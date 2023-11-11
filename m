From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix python311Packages.pynndescent & .umap-learn
Date: Sat, 11 Nov 2023 00:21:43 +0000
Message-ID: <266748.c1806590515@nixpkgs.nixlore.dev>
In-Reply-To: <266748@nixpkgs.nixlore.dev>
References: <266748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266748#issuecomment-1806590515
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put another commit on top which fixes the umap-learn python module by updating it. The update fixes the failing tests. The package depends on pynndescent, which is the reason I added it to the same branch. I hope this isn't too confusing.
