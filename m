From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: Prevent unnecessary rebuilds
Date: Fri, 14 Jun 2024 19:51:07 +0000
Message-ID: <319878.r2119148220@nixpkgs.nixlore.dev>
In-Reply-To: <319878@nixpkgs.nixlore.dev>
References: <319878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319878#pullrequestreview-2119148220
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ diff -r -u4 /nix/store/m7dra1yiynxlccn4g6f0iqgw2219ra99-test-driver /nix/store/vllk4d3brpnqz4vw42pm9j4n1lvdqs33-source
Only in /nix/store/m7dra1yiynxlccn4g6f0iqgw2219ra99-test-driver: default.nix
Only in /nix/store/m7dra1yiynxlccn4g6f0iqgw2219ra99-test-driver: nixos-test-driver-docstrings.nix
Only in /nix/store/m7dra1yiynxlccn4g6f0iqgw2219ra99-test-driver: shell.nix
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
