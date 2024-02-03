From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sgx-sdk: 2.21 -> 2.23
Date: Sat, 03 Feb 2024 07:56:54 +0000
Message-ID: <283405.r1860926050@nixpkgs.nixlore.dev>
In-Reply-To: <283405@nixpkgs.nixlore.dev>
References: <283405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283405#pullrequestreview-1860926050
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good!

Ran `nixpkgs-review` on my machine, and all packages were built.
```shell
$ nix run 'nixpkgs#nixpkgs-review' pr 283405
...
4 packages built:
sgx-azure-dcap-client sgx-psw sgx-sdk sgx-ssl
...
```
