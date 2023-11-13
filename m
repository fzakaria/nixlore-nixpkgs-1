From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: unbreak
Date: Mon, 13 Nov 2023 09:33:17 +0000
Message-ID: <267117.c1807770270@nixpkgs.nixlore.dev>
In-Reply-To: <267117@nixpkgs.nixlore.dev>
References: <267117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267117#issuecomment-1807770270
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was there last i checked. There has been discussions lately about hosting costs for build logs. I'm not aware of all steps implemented, but pruning might be one of them. No longer is the raw s3 bucket endpoint used on hydra, but a CDN endpoint instead
