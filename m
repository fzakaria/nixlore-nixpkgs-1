From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Tue, 04 Mar 2025 23:30:08 +0000
Message-ID: <338281.c2699242192@nixpkgs.nixlore.dev>
In-Reply-To: <338281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#issuecomment-2699242192
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird... `versionCheckHook` fails for me on `x86_64-darwin`:
```
versionCheckHook: /nix/store/ffhv931wvy2ajd1ghznfgv44igd0p5b1-nesting-0.3.0/bin/nesting was not found, or is not an executable
```
