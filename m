From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPypi: passthru pname, version and format
Date: Tue, 19 Nov 2024 14:10:52 +0000
Message-ID: <357204.c2485827641@nixpkgs.nixlore.dev>
In-Reply-To: <357204@nixpkgs.nixlore.dev>
References: <357204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357204#issuecomment-2485827641
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you are doing here is shifting the breakage onto me, because I run python-updates every other month.

What the azure tools are doing is super unsustainable either way.  Can't they use `pythonRelaxDeps` more?
