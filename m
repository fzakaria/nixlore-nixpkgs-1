From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: 0.18.1 -> 0.19.0
Date: Tue, 17 Jun 2025 10:54:45 +0000
Message-ID: <417503.c2979898002@nixpkgs.nixlore.dev>
In-Reply-To: <417503@nixpkgs.nixlore.dev>
References: <417503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417503#issuecomment-2979898002
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rski@rski ~/C/n/nixpkgs (master)> ls -lahd ./result
Permissions Size User Date Modified Name
lrwxrwxrwx     - rski 17 Jun 13:52  ./result -> /nix/store/0286ripm24a4dl0rq5znxfna7nssnkaq-gotools-0.34.0
rski@rski ~/C/n/nixpkgs (master)> ls ./result/bin/gofix
./result/bin/gofix
rski@rski ~/C/n/nixpkgs (master)> ls -lahd ./result
Permissions Size User Date Modified Name
lrwxrwxrwx     - rski 17 Jun 13:52  ./result -> /nix/store/0286ripm24a4dl0rq5znxfna7nssnkaq-gotools-0.34.0
rski@rski ~/C/n/nixpkgs (master)> ./result/bin/gofix -help
gofix: apply fixes based on go:fix comment directives
```
ok, seems like gotools already provided this by accident. It's not good for two derivations to provide the exact same thing, at a different version so this pr actually fixes things!
