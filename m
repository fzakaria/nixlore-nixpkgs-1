From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nmap fails on darwin: liblinear.so.5 not loaded
Date: Mon, 02 Sep 2024 20:20:00 +0000
Message-ID: <333530.c2325269416@nixpkgs.nixlore.dev>
In-Reply-To: <333530@nixpkgs.nixlore.dev>
References: <333530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333530#issuecomment-2325269416
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround:

```shell
nix shell 'nixpkgs/24.05#nmap'
```
