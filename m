From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Sun, 17 Nov 2024 20:45:10 +0000
Message-ID: <355753.c2481544788@nixpkgs.nixlore.dev>
In-Reply-To: <355753@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#issuecomment-2481544788
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER none of my nixpkgs-reviews have built `tests.writers.simple.fsharpNoNugetDeps`.  I'm not sure why that is.  Do you have any idea?

I don't know, I've looked at nixpkgs-review and there weren't any changes related to running tests either, I wonder if it somehow pulled things from ofborg instead of evaluating manually, but I'm really not sure
