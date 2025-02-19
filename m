From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_timescaledb-parallel-copy_0.4.0_=E2=86=92_0?= =?utf-8?q?.9.0?=
Date: Wed, 19 Feb 2025 12:36:59 +0000
Message-ID: <383368.c2668532595@nixpkgs.nixlore.dev>
In-Reply-To: <383368@nixpkgs.nixlore.dev>
References: <383368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383368#issuecomment-2668532595
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hashes seem to be:

```nix
  timescaledb-parallel-copy' = pkgs.buildGoModule rec {
    pname = "timescaledb-parallel-copy";
    version = "0.9.0";

    src = pkgs.fetchFromGitHub {
      owner = "timescale";
      repo = pname;
      rev = "v${version}";
      sha256 = "sha256-vd+2KpURyVhcVf2ESHcyZLJCw+z+WbnTJX9Uy4ZAPoE=";
    };

    vendorHash = "sha256-MRso2uihMUc+rLwljwZZR1+1cXADCNg+JUpRcRU918g=";

    ...
  };
```
