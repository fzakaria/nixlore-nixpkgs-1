From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cffi: include patch to fix clang error
Date: Wed, 26 Jun 2024 11:25:07 +0000
Message-ID: <322614.c2191455975@nixpkgs.nixlore.dev>
In-Reply-To: <322614@nixpkgs.nixlore.dev>
References: <322614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322614#issuecomment-2191455975
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, I didn't realize how many packages depended on this. I have so far only confirmed that it builds, but both my NixOS and nix-darwin installations are still busy right now rebuilding what feels like 90% of packages...
