From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Fri, 27 Jun 2025 12:47:12 +0000
Message-ID: <409821.c3012968638@nixpkgs.nixlore.dev>
In-Reply-To: <409821@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#issuecomment-3012968638
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea if rebasing the package.json patches gets annoying at some point: Just let it download & install the openapi-generator package and then `rm node_modules/.bin/openapi-generator-cli` in preBuild
