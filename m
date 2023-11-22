From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyter-server: 2.7.3 -> 2.10.1
Date: Wed, 22 Nov 2023 10:38:31 +0000
Message-ID: <262699.c1822515427@nixpkgs.nixlore.dev>
In-Reply-To: <262699@nixpkgs.nixlore.dev>
References: <262699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262699#issuecomment-1822515427
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks innocuous enough. I looked at a few of the failed packages and only saw `jupyterlab-git` as a potential real failure, as it depends directly on `jupyter-server`. Are the other failures spurious?
