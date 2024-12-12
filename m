From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPypi - predicted wheel urls return error 404 and pypi.org resets connection
Date: Thu, 12 Dec 2024 16:35:55 +0000
Message-ID: <344218.c2539451904@nixpkgs.nixlore.dev>
In-Reply-To: <344218@nixpkgs.nixlore.dev>
References: <344218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344218#issuecomment-2539451904
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with mediapipe

```
https://files.pythonhosted.org/packages/py2.py3/m/mediapipe/mediapipe-0.10.18-cp312-cp312-manylinux_2_17_x86_64.manylinux2014_x86_64.whl -> 404
https://files.pythonhosted.org/packages/py2.py3/s/serpy/serpy-0.3.1-py2.py3-none-any.whl  -> OK
```

I don't think this is an issue with nix, npkgs, pypi is not hosting these properly. (my workaround is, fetchurl with url from pypi downloads)
