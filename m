From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyter-server: 2.7.3 -> 2.10.1
Date: Wed, 22 Nov 2023 10:53:53 +0000
Message-ID: <262699.c1822540823@nixpkgs.nixlore.dev>
In-Reply-To: <262699@nixpkgs.nixlore.dev>
References: <262699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262699#issuecomment-1822540823
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most failures are false positives, and I fixed jupyterlab-git in https://github.com/NixOS/nixpkgs/pull/262742.
~~However, updating to 2.10.1 is messy and seems to break jupyterhub and others.~~
