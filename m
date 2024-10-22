From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: prevent propagating inputs
Date: Tue, 22 Oct 2024 21:06:26 +0000
Message-ID: <300186.c2430286198@nixpkgs.nixlore.dev>
In-Reply-To: <300186@nixpkgs.nixlore.dev>
References: <300186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300186#issuecomment-2430286198
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nils@coolhost git % nix-shell -I nixpgks=nixpkgs/ -p awscli2
> 
> [nix-shell:~/git]$ echo $PYTHONPATH
> /nix/store/q6jbqisxlyfgc9silwsbx18615hzqm4s-awscli2-2.17.56/lib/python3.12/site-packages:/nix/store/hsm46gb1v23albg35rg9zynqaqpisdfp-python3.12-awscrt-0.21.5/lib/python3.12/site-packages:/nix/store/9pj4rzx5pbynkkxq1srzwjhywmcfxws3-python3-3.12.5/lib/python3.12/site-packages:/nix/store/7qxfbqaxpm2p996pirdkfncssd0ibfpk-python3.12-bcdoc-0.16.0/lib/python3.12/site-packages:/nix/store/lc1934dqdwsh0bkj0vhl7xcz6r096kkc-python3.12-botocore-1.34.131/lib/python3.12/site-packages:/nix/store/29hbgardqlyfkhrkgbq9l7hm6gz7nksb-python3.12-jmespath-1.0.1/lib/python3.12/site-packages:/nix/store/7xcm40gv7smbjfgz6vnc07lawzig3jzq-python3.12-python-dateutil-2.8.2/lib/python3.12/site-packages:/nix/store/jj3x88hplf0mircnpk5dlihwi5n8byml-python3.12-six-1.16.0/lib/python3.12/site-packages:/nix/store/nx6f25bp952q347cg6rviq0gr6w3zh6q-python3.12-urllib3-1.26.18/lib/python3.12/site-packages:/nix/store/4vl1z5v2fpxpn24pap1brzzbq3cfvvrn-python3.12-colorama-0.4.6/lib/python3.12/site-packages:/nix/store/7r6vw71l8v89didff5mn433sdvrxlgj5-python3.12-cryptography-43.0.0/lib/python3.12/site-packages:/nix/store/zhhvqqzqa24yjd0f94hxiw0g54dryq4k-python3.12-cffi-1.17.0/lib/python3.12/site-packages:/nix/store/zx2a6h5l08n5n3lzp3vd8qdw2sba5gjm-python3.12-pycparser-2.22/lib/python3.12/site-packages:/nix/store/zy366n02kswvnmbx2fln3z82gh30ka25-python3.12-distro-1.9.0/lib/python3.12/site-packages:/nix/store/clxc3wi11ldrmxcp4k0j1318mpc9s3cn-python3.12-docutils-0.21.2/lib/python3.12/site-packages:/nix/store/asgmbkfkzxh2ax58142i66kma5m68rql-python3.12-prompt-toolkit-3.0.47/lib/python3.12/site-packages:/nix/store/i6gyk48xlaaly7hjdc9sandsqbqnlyjy-python3.12-wcwidth-0.2.13/lib/python3.12/site-packages:/nix/store/miy5glhs7a9gwdjyfxg7vb4pmrd7hkqf-python3.12-pyyaml-6.0.2/lib/python3.12/site-packages:/nix/store/xsynr0f2vcsmiv2zl1gnmldqqf3gmf8z-python3.12-ruamel-yaml-0.18.6/lib/python3.12/site-packages:/nix/store/cq8m84712z54r0lzqfcrdiz2gp1brx3n-python3.12-ruamel-base-1.0.0/lib/python3.12/site-packages:/nix/store/mix55ar681xp6r900mhi46b0z982ic2y-python3.12-ruamel-yaml-clib-0.2.7/lib/python3.12/site-packages
> ```

there is a typo :-) hint: nixpkgs
