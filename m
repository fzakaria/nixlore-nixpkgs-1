From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocsinventory-agent: init at 2.10.1
Date: Tue, 31 Oct 2023 21:14:07 +0000
Message-ID: <264172.c1788044235@nixpkgs.nixlore.dev>
In-Reply-To: <264172@nixpkgs.nixlore.dev>
References: <264172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264172#issuecomment-1788044235
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I testes it on my macOS (14.0) with M2. Log attached

```
nix build .#ocsinventory-agent --extra-experimental-features nix-command --extra-experimental-features flakes
path '/Volumes/extend/src/nixpkgs/pkgs/by-name/oc/ocsinventory-agent' does not contain a 'flake.nix', searching up
```


```
$ ./result/bin/ocsinventory-agent --local=/tmp --debug
```
log link: https://gist.github.com/Endle/b236ab0b3e66a62dcf3f79638c506de2
