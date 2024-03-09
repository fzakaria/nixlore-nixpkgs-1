From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scsh: fix build on darwin
Date: Sat, 09 Mar 2024 22:30:40 +0000
Message-ID: <294559.r1926325605@nixpkgs.nixlore.dev>
In-Reply-To: <294559@nixpkgs.nixlore.dev>
References: <294559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294559#pullrequestreview-1926325605
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build succeeded on `aarch64-darwin`, binary started and poking around with the commands a bit, I couldn't find any obvious issues.

Output of `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 294559"`:

```
$ git merge --no-commit --no-ff a0dd471783f5747f50f8b4171d2f165d53d90074
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/Users/feuh/.cache/nixpkgs-review/pr-294559/nixpkgs nixpkgs-overlays=/tmp/tmp045fncvr --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation -f /Users/feuh/.cache/nixpkgs-review/pr-294559/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/294559

4 packages built:
deco pell scsh usync
```

Reviewed-by: iFreilicht <iFreilicht@users.noreply.github.com>
