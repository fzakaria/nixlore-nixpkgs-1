From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkPythonMetaPackage: init meta package function (and psycopg2-binary)
Date: Thu, 29 Aug 2024 08:42:27 +0000
Message-ID: <337621.c2317040869@nixpkgs.nixlore.dev>
In-Reply-To: <337621@nixpkgs.nixlore.dev>
References: <337621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337621#issuecomment-2317040869
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very nice! I wonder if it would make sense to turn this into a function to produce such a package that could also be used for e.g. https://pypi.org/project/phonenumberslite/

Good idea! I've added a `mkPythonMetaPackage` function to the Python set and changed `psycopg2-binary` to use it.
