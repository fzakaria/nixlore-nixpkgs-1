From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nsight_compute: fix
Date: Thu, 03 Jul 2025 17:19:37 +0000
Message-ID: <421728.r2983992413@nixpkgs.nixlore.dev>
In-Reply-To: <421728@nixpkgs.nixlore.dev>
References: <421728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421728#pullrequestreview-2983992413
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the fix!

Please make sure to keep `outputBin`, since different components may end up in different outputs.
