From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: 0.0.9 -> 0.0.9-unstable-2024-08-15
Date: Tue, 20 Aug 2024 05:33:12 +0000
Message-ID: <334910.r2247003726@nixpkgs.nixlore.dev>
In-Reply-To: <334910@nixpkgs.nixlore.dev>
References: <334910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334910#pullrequestreview-2247003726
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! Tested with `nix repl`:

```
nix-repl> :b inputs.test.legacyPackages.x86_64-linux.iamb

This derivation produced the following outputs:
  out -> /nix/store/23c6lczn83qhcggi58qccb62c5aq25kn-iamb-0.0.9-unstable-2024-08-15
```

Reviewed-by: Nanotwerp <Nanotwerp@users.noreply.github.com>
