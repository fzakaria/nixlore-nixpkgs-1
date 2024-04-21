From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storm: 2.4.0 -> 2.6.2
Date: Sun, 21 Apr 2024 11:23:16 +0000
Message-ID: <305407.c2068009022@nixpkgs.nixlore.dev>
In-Reply-To: <305407@nixpkgs.nixlore.dev>
References: <305407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305407#issuecomment-2068009022
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build . -A storm.tests
this derivation will be built:
  /nix/store/9lflf8h0h7icxn5vdmwff03iva92a81j-apache-storm-2.6.2-test-version.drv
building '/nix/store/9lflf8h0h7icxn5vdmwff03iva92a81j-apache-storm-2.6.2-test-version.drv'...
storm version returned a non-zero exit code.
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1: /nix/store/3frbzdqvb3raqc02k4n5w7q8hkj232q9-apache-storm-2.6.2/bin/storm: cannot execute: required file not found
```

Do you get this too? nixos x86_64
