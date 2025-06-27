From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Fri, 27 Jun 2025 13:57:04 +0000
Message-ID: <409821.c3013178038@nixpkgs.nixlore.dev>
In-Reply-To: <409821@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#issuecomment-3013178038
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another idea if rebasing the package.json patches gets annoying at some point: Just let it download & install the openapi-generator package and then `rm node_modules/.bin/openapi-generator-cli` in preBuild

I just take the idea, thanks. I'm not really familiar with how things work in node.js ecosystem.
