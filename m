From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: superfluous use of `pname`
Date: Thu, 29 Aug 2024 17:17:06 +0000
Message-ID: <277994.c2318421051@nixpkgs.nixlore.dev>
In-Reply-To: <277994@nixpkgs.nixlore.dev>
References: <277994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-2318421051
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there agreement on how to treat `fetchPypi`? Since the `pname` of a Python package is supposed to be identical, barring [PEP 503 normalization](https://peps.python.org/pep-0503/#normalized-names), to its name on PyPI, I'd argue that use of `inherit pname` is warranted in `fetchPypi`.
