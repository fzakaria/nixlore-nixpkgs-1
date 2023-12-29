From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Allow relative lua modules at runtime
Date: Fri, 29 Dec 2023 14:34:34 +0000
Message-ID: <273342.c1872135114@nixpkgs.nixlore.dev>
In-Reply-To: <273342@nixpkgs.nixlore.dev>
References: <273342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273342#issuecomment-1872135114
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good, figured it out! From the base directory of this repo I was able to run the test like this:

```
nix build .#lua.tests.checkRelativeImports 
```
