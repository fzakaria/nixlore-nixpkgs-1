From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pythonImportsCheckHook: doesn't work with .pth files
Date: Thu, 18 Apr 2024 14:59:50 +0000
Message-ID: <289340.c2064125564@nixpkgs.nixlore.dev>
In-Reply-To: <289340@nixpkgs.nixlore.dev>
References: <289340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289340#issuecomment-2064125564
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs has recently stopped to ship a sitecustomize.py with each and every python environment in https://github.com/NixOS/nixpkgs/commit/234bb31f611f43f8b744b305ab82035de637aaca,

🎉 I wasn't even aware of the PR or the issue. Makes me wonder if this might fix the problem where jupyter kernels installed from venvs forget about the wrapper

> `... > $out/${python.sitePackages}/sitecustomize.py`

What happens if we include in the same environment two python packages each shipping a `sitecustomize.py`?
