From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpypi fail with curl 404
Date: Sun, 05 Jan 2025 09:57:28 +0000
Message-ID: <369009.c2571569047@nixpkgs.nixlore.dev>
In-Reply-To: <369009@nixpkgs.nixlore.dev>
References: <369009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369009#issuecomment-2571569047
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit a similar snag. `https://pypi.io/packages/source/g/git-aggregator/git-aggregator-4.0.2.tar.gz` does not exist, it is at `https://files.pythonhosted.org/packages/ba/59/770f5583ed3194a495bc1ab85d975183d4a7878506d61c36100f5c583592/git_aggregator-4.0.2.tar.gz`. It seems like PyPI went content-addressed as of last october at the latest...
