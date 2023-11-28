From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] More pkg config modules
Date: Tue, 28 Nov 2023 00:41:53 +0000
Message-ID: <261323.c1828877142@nixpkgs.nixlore.dev>
In-Reply-To: <261323@nixpkgs.nixlore.dev>
References: <261323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261323#issuecomment-1828877142
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a76390f69cbc559d7e10f42850d4d318a361f357 removed all other tests from `python311.tests`.

```
nix-repl> python311.tests
{ pkg-config = «derivation /nix/store/b6zsmvd4g09s15xd9s4yhrw8j3ydr3r5-check-meta-pkg-config-modules-for-python3-3.11.4.drv»; }
```

before

```
nix-repl> python311.tests 
{ condaExamplePackage = «derivation /nix/store/nnnwbnkf4fccg8ksllsix6lpkzv54lmg-import-requests.drv»;
  cpython-gdb = «derivation /nix/store/m8i9wjdwclk110f83vq20xjrcmjnjkg8-python-gdb.drv»;
  nix-pythonprefix-mypy = «derivation /nix/store/06zp6dq15hr94x62rxzi5bik9mshqqgz-python3-3.11.4-site-prefix-mypy-test.drv»;
  nixenv = «derivation /nix/store/8jjpmvbfz11cyb51zmnqzlwa03q0plks-python3-3.11.4-tests-nixenv.drv»;
  nixenv-venv = «derivation /nix/store/y1g9iw19mf51dxbnf8i8hwa51izp4cix-python3-3.11.4-tests-nixenv-venv.drv»;
  nixenv-virtualenv = «derivation /nix/store/fwmjilkjf63qicch8kl357h7r2mh5x15-python3-3.11.4-tests-nixenv-virtualenv.drv»;
  override = { ... }; overrideDerivation = «lambda @ /home/hexa/git/nixos/bisect/lib/customisation.nix:89:32»;
  plain = «derivation /nix/store/n24ja6cyk6sslkvx1fzpsghi1zbilzfg-python3-3.11.4-tests-plain.drv»;
  plain-venv = «derivation /nix/store/x7mlj9liay7bp2azvsk52lv2ri9wggbx-python3-3.11.4-tests-plain-venv.drv»;
  test-packageOverrides = «derivation /nix/store/hcp6ikhyfp6d655im167d0z79znqp6h5-python3-3.11.4-env.drv»;
  test-pythonPackagesExtensions = «derivation /nix/store/9spzwgdb7ad7r0h548m4pmqd90g4djcx-python3.11-setuptools-68.0.0.drv»;
  tkinter = «derivation /nix/store/gxq749s60h6jw6wr1wipvrq1xrmp4adz-python3-3.11.4-tkinter-test.drv»; }
```
