From: "josvazg" <josvazg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-controller-tools: 0.16.1 -> 0.16.3
Date: Tue, 17 Sep 2024 14:56:40 +0000
Message-ID: <342562.c2356129450@nixpkgs.nixlore.dev>
In-Reply-To: <342562@nixpkgs.nixlore.dev>
References: <342562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342562#issuecomment-2356129450
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test:
```shell
$ nix-build -A pkgs.kubernetes-controller-tools   
...
/nix/store/24sqlf1gyalqyk2snz3z8v1anf93dlhv-controller-tools-0.16.3

$ /nix/store/24sqlf1gyalqyk2snz3z8v1anf93dlhv-controller-tools-0.16.3/bin/controller-gen --version
Version: v0.16.3
```
