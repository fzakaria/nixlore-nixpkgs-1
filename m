From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.apsimx: fixed build
Date: Sat, 02 Mar 2024 08:09:25 +0000
Message-ID: <289818.c1974701273@nixpkgs.nixlore.dev>
In-Reply-To: <289818@nixpkgs.nixlore.dev>
References: <289818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289818#issuecomment-1974701273
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The R package itself is gpl3, so I guess that's fine, no?

https://cran.r-project.org/web/packages/apsimx/index.html

I guess we could provide the package still, and user would need to provide APSIM on their own ?
