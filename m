From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update moto and dependency py-partiql-parser to latest versions
Date: Sun, 26 Nov 2023 10:09:51 +0000
Message-ID: <269922.c1826742002@nixpkgs.nixlore.dev>
In-Reply-To: <269922@nixpkgs.nixlore.dev>
References: <269922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269922#issuecomment-1826742002
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather iterate on the flakiness of the test suite and report issues upstream than remove parallel testing. The package gets rebuilt fairly often, and running the test suite sequentially takes 45 minutes, while running it in parallel, as upstream partially does, takes 2-3 minutes.
