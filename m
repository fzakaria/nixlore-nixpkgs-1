From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-testinfra: 9.0.0 -> 10.0.0
Date: Thu, 16 Nov 2023 15:22:11 +0000
Message-ID: <267699.c1814671293@nixpkgs.nixlore.dev>
In-Reply-To: <267699@nixpkgs.nixlore.dev>
References: <267699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267699#issuecomment-1814671293
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/cki427ndqca730qxnr8dj2h4sgx0v9h6-python3.10-pytest-testinfra-10.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >         import salt.client
       >     except ImportError:
       > >       raise RuntimeError("You must install salt package to use the salt backend")
       > E       RuntimeError: You must install salt package to use the salt backend
       >
       > testinfra/backend/salt.py:16: RuntimeError
       > =========================== short test summary info ============================
       > FAILED test/test_backends.py::test_backend_importables - RuntimeError: You must install salt package to use the salt backend
       > ========================= 1 failed, 69 passed in 8.09s =========================
       > /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
