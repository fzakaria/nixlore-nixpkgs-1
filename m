From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fichub-cli: init at 0.10.3
Date: Sat, 20 Jul 2024 17:06:03 +0000
Message-ID: <325173.c2241217129@nixpkgs.nixlore.dev>
In-Reply-To: <325173@nixpkgs.nixlore.dev>
References: <325173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325173#issuecomment-2241217129
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 disabling all tests with `disabledTestPaths` makes the package fail to build on both linux and darwin:
```
============================= test session starts ==============================
platform linux -- Python 3.12.4, pytest-8.2.2, pluggy-1.5.0
rootdir: /build/fichub_cli-0.10.2
configfile: pyproject.toml
collecting ... ^Mcollected 0 items

============================ no tests ran in 0.02s =============================
/nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
```
