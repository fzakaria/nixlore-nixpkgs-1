From: "charB66" <charB66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exegol: 4.3.10 -> 4.3.11
Date: Fri, 18 Apr 2025 12:25:43 +0000
Message-ID: <399537.r2778437603@nixpkgs.nixlore.dev>
In-Reply-To: <399537@nixpkgs.nixlore.dev>
References: <399537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399537#pullrequestreview-2778437603
X-GitHub-Login: charB66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested, works fine, LGFaM.

```shell
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 399537"
--------- Report for 'x86_64-linux' ---------
2 packages built:
exegol exegol.dist

exegol.dist-x86_64-linux -> /nix/store/zw914bg6h8cm6zq93pn0rb30s3la4d3f-exegol-4.3.11-dist
exegol-x86_64-linux -> /nix/store/jcg256qacqbh0430rsyf8as7p74mq2zs-exegol-4.3.11
```

Reviewed-by: charB66 <charB66@users.noreply.github.com>
