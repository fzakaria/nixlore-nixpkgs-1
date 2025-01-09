From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ImageMagick: use same version as main imagemagick package
Date: Thu, 09 Jan 2025 09:46:20 +0000
Message-ID: <372231.r2539339399@nixpkgs.nixlore.dev>
In-Reply-To: <372231@nixpkgs.nixlore.dev>
References: <372231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372231#pullrequestreview-2539339399
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds/tests OK on linux-amd64

The `chmod -R +rwX .` looks a bit unusual, could you help me understand why this is needed?
