From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages: drop symlinks & split outputs
Date: Mon, 09 Mar 2026 01:39:06 +0000
Message-ID: <276846.c4020568647@nixpkgs.nixlore.dev>
In-Reply-To: <276846@nixpkgs.nixlore.dev>
References: <276846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276846#issuecomment-4020568647
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix path-info -h --closure-size github:nixos/nixpkgs/master#pkgsRocm.llama-cpp                                               nix-shell-env
/nix/store/fqajbgm9jlwhbn24g4gjlgwv228xs1q7-llama-cpp-8184         3.3 GiB
```

Typical llama-cpp closure these days is 3GiB.
