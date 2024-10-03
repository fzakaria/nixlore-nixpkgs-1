From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pebble: 2.4.0 -> 2.6.0
Date: Thu, 03 Oct 2024 15:00:19 +0000
Message-ID: <331721.c2391648254@nixpkgs.nixlore.dev>
In-Reply-To: <331721@nixpkgs.nixlore.dev>
References: <331721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331721#issuecomment-2391648254
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [nixosTests.acme on aarch64-darwin Details](https://github.com/NixOS/nixpkgs/pull/331721/checks?check_run_id=31027141323) include the following:

```
error: a 'aarch64-linux' with features {} is required to build '/nix/store/74sagphiibdwpy2if8wagijl3phz918s-boot.json.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
