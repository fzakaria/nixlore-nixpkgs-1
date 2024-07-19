From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools, thrift: Fix setuptools to give thrift python 3.12 support
Date: Fri, 19 Jul 2024 13:48:46 +0000
Message-ID: <328415.c2239226169@nixpkgs.nixlore.dev>
In-Reply-To: <328415@nixpkgs.nixlore.dev>
References: <328415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328415#issuecomment-2239226169
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda try to make a normal plain vanilla python venv. 
1. Then try to `import distutils`, you get `ModuleNotFoundError: No module named 'distutils'`
2. `pip install setuptools`
3. Now `import distutils` works without importing `setuptools`
