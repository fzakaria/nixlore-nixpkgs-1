From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unbundle vendored libraries
Date: Fri, 03 Jan 2025 16:50:46 +0000
Message-ID: <370353.c2569530174@nixpkgs.nixlore.dev>
In-Reply-To: <370353@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353#issuecomment-2569530174
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked with Wez in Matrix and he said he will update the embedded `freetype` libraries. Also the only reason there is a fork is because Freetype repo in GitLab was slow to clone from GitHub and the GitHub fork was out of date (this doesn't seem to be an issue anymore though).  

There is no plan to support system libraries though, so I think the best thing for now will be to switch to unstable branch for Wezterm. Once this happens I can open a PR switching to unstable, does this looks like a good solution @SuperSandro2000 @emilazy ?
