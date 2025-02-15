From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: disable features requiring isa-l if not available
Date: Sat, 15 Feb 2025 14:03:23 +0000
Message-ID: <382105.c2660938618@nixpkgs.nixlore.dev>
In-Reply-To: <382105@nixpkgs.nixlore.dev>
References: <382105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382105#issuecomment-2660938618
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, worked with no problem:
```txt
this derivation will be built:
  /nix/store/4pd0sc70jqdicyn5wh9pvccww81ccwir-xrootd-test-xrdcp-5.7.1-s9k672sipn4r3w6349vkgb9k8wr7i7wn.drv
building '/nix/store/4pd0sc70jqdicyn5wh9pvccww81ccwir-xrootd-test-xrdcp-5.7.1-s9k672sipn4r3w6349vkgb9k8wr7i7wn.drv'...
[191.5MB/191.5MB][100%][==================================================][1.227MB/s]
/nix/store/9fqwgjpj7pqn3na7y63c72124x3742ng-xrootd-test-xrdcp-5.7.1-s9k672sipn4r3w6349vkgb9k8wr7i7wn
```
