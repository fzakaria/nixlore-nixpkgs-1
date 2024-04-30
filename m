From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Tue, 30 Apr 2024 12:20:22 +0000
Message-ID: <302759.c2085180866@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2085180866
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you split the unrelated changes with each their own commit (for instance replacing the top level `playwright` attribute should be its own commit) ? it makes reviewing easier, as well as the possibility to revert a subset of changes in case of issue
