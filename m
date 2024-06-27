From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: enable systemd support
Date: Thu, 27 Jun 2024 01:40:57 +0000
Message-ID: <322776.c2192893261@nixpkgs.nixlore.dev>
In-Reply-To: <322776@nixpkgs.nixlore.dev>
References: <322776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322776#issuecomment-2192893261
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I intended with this PR was to fix the build such that the binary and systemd service files are available, which is sufficient to make the requested functionality possible. (i.e. the package can then be added to the appropriate package lists including `systemd.packages`.) I don't know what libcanberra is nor really want to spend the time figuring that out, nor am I prepared to maintain a new module for it.
