From: "andrew-myer" <andrew-myer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.74.0 -> 1.104.0
Date: Sat, 25 Jan 2025 01:02:52 +0000
Message-ID: <355763.c2613688192@nixpkgs.nixlore.dev>
In-Reply-To: <355763@nixpkgs.nixlore.dev>
References: <355763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355763#issuecomment-2613688192
X-GitHub-Login: andrew-myer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the python312Packages.semgrep is still getting the `rpds` error in `nixpkgs-review`. I'm able to run normally with 
```
nix run .#python312Packages.semgrep -- scan --metrics=off --config 'r/generic.unicode.security.bidi.contains-bidirectional-characters'
```
