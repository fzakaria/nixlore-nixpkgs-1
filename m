From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.llama-cpp-python: enable parallel building
Date: Mon, 24 Feb 2025 01:07:41 +0000
Message-ID: <384598.c2677245231@nixpkgs.nixlore.dev>
In-Reply-To: <384598@nixpkgs.nixlore.dev>
References: <384598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384598#issuecomment-2677245231
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git show
commit faf75b65ae18408c249be32019f800de5a90c7c3 (HEAD -> cores, kirillrdy/cores)
Author: Kirill Radzikhovskyy <kirillrdy@gmail.com>
Date:   Mon Feb 24 07:11:12 2025 +1100

    python312Packages.llama-cpp-python: enable parallel building
```
```
 nix-build -A python312Packages.llama-cpp-python
/nix/store/n5x7vavw2cmx2pz7pxj6k7pkw814war6-python3.12-llama-cpp-python-0.3.6

```
