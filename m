From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-openwakeword terminated by signal SIGILL (Illegal instruction)
Date: Mon, 25 Nov 2024 18:10:09 +0000
Message-ID: <358973.c2498713948@nixpkgs.nixlore.dev>
In-Reply-To: <358973@nixpkgs.nixlore.dev>
References: <358973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358973#issuecomment-2498713948
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyPi

```console
❯ nix path-info --derivation github:NixOS/nixpkgs/nixos-24.11#wyoming-openwakeword --recursive | grep tensorflow
[45.7 MiB DL]/nix/store/7jriah484029w7m5rnf0mjgqq07bw8s9-tensorflow_estimator-2.15.0-py2.py3-none-any.whl.drv
/nix/store/6h3v0mb1cx0grqmhizjg9a7jfn9vqfg8-python3.12-tensorflow-estimator-2.15.0.drv
/nix/store/9f7kqb69yj916mz050mjgj2v647n5qjb-tensorflow_cpu-2.18.0-cp312-cp312-manylinux_2_17_x86_64.manylinux2014_x86_64.whl.drv
/nix/store/38hvm2cpx13vcnszrx3r5ra1ygh95vpq-python3.12-tensorflow-2.18.0.drv

❯ nix path-info --derivation github:NixOS/nixpkgs/nixos-24.05#wyoming-openwakeword --recursive | grep tensorflow
/nix/store/d66q5sh2fp6qdp69wwx3a2xmziar086m-tensorflow_estimator-2.11.0-py2.py3-none-any.whl.drv
/nix/store/62kz9wzp6diivxh8ab7l7gc5lgzcvxdg-python3.11-tensorflow-estimator-2.11.0.drv
/nix/store/5w169ckmwk0jfgsfrc0dv59di5smj21r-tensorflow-deps-merged.drv
/nix/store/ixj73jp45cdnx3p694gs3s9avd07fqfk-tensorflow-2.13.0-deps.tar.gz.drv
/nix/store/6sdqpx9d5hr89yz1gg8mncwhz6lm7qxp-tensorflow-2.13.0.drv
/nix/store/isjphw15ax682z95qrmsh92j108qy3p6-python3.11-tensorflow-2.13.0.drv
```
