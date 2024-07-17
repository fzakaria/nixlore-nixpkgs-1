From: "k-e-l-p" <k-e-l-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender fails to load the ucupaint add-on due to missing 'distutils' python package.
Date: Wed, 17 Jul 2024 20:20:28 +0000
Message-ID: <327664.c2234199471@nixpkgs.nixlore.dev>
In-Reply-To: <327664@nixpkgs.nixlore.dev>
References: <327664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327664#issuecomment-2234199471
X-GitHub-Login: k-e-l-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. i failed to notice that the console output was from one of my attempts to find the right package that would remedy the issue.
I tried the method used above with:
* `python3packages.setuptools`
* `python3packages.distutils-extra`
* `python3packages.distlib`

Basically anything that looked right when searching for `distutils` in nixpkgs
