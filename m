From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Failure: `biopython`
Date: Mon, 15 Apr 2024 07:37:04 +0000
Message-ID: <292138.c2055893534@nixpkgs.nixlore.dev>
In-Reply-To: <292138@nixpkgs.nixlore.dev>
References: <292138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292138#issuecomment-2055893534
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that latest 1.84-dev works.

We have to wait for update to be tagged.

Until then, you can modify on `biopython.nix` to use

```nix
  src = fetchFromGitHub {
    owner = "biopython";
    repo = "biopython";
    rev = "0bf30315fafcef2a499f40d9d42b5e5b06fc9336";
    hash = "sha256-i57c8CQEsUin0u9zsFKfxJ6D4w+lHLUGUOV6r0ENKtQ=";
  };
```
