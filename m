From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-hcl2: init at 4.3.4
Date: Tue, 02 Jul 2024 11:14:06 +0000
Message-ID: <323978.c2202801361@nixpkgs.nixlore.dev>
In-Reply-To: <323978@nixpkgs.nixlore.dev>
References: <323978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323978#issuecomment-2202801361
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium After adding `pytestCheckHook` it fails with:

```sh
> Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.11.9, pytest-8.1.1, pluggy-1.4.0
       > rootdir: /build/python-hcl2-4.3.4
       > configfile: pyproject.toml
       > collected 0 items
       >
       > ============================ no tests ran in 0.01s =============================
       > /nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
```

Any idea why this might happen? I don’t see a lot of helpful information to figure out the fix.
