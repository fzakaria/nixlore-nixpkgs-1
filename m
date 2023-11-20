From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry with python 3.8 `sphinx-7.2.6 not supported for interpreter python3.8`
Date: Mon, 20 Nov 2023 15:05:10 +0000
Message-ID: <268731.c1819238702@nixpkgs.nixlore.dev>
In-Reply-To: <268731@nixpkgs.nixlore.dev>
References: <268731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268731#issuecomment-1819238702
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although, may I ask on what grounds?

Because it would probably be extra work to make sphinx work with Python 3.8. Feel free to submit a PR.
Here's the upstream reference: https://github.com/sphinx-doc/sphinx/blob/master/pyproject.toml#L16
