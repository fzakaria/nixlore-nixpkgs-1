From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: failed to prepare subPath
Date: Sun, 18 May 2025 05:08:54 +0000
Message-ID: <408044.c2888773551@nixpkgs.nixlore.dev>
In-Reply-To: <408044@nixpkgs.nixlore.dev>
References: <408044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408044#issuecomment-2888773551
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your quick response.

After setting:

```nix
  inputs = {
    nixpkgs.url = "github:numinit/nixpkgs/k3s/util-linux-fixes";
  };
```

The test succeeds.

Does this fix also k8s?
