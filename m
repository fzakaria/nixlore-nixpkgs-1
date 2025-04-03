From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plemoljp-hs: 2.0.3 -> 2.0.4
Date: Thu, 03 Apr 2025 05:04:55 +0000
Message-ID: <395563.c2774504749@nixpkgs.nixlore.dev>
In-Reply-To: <395563@nixpkgs.nixlore.dev>
References: <395563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395563#issuecomment-2774504749
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed a CI

>Eval / Eval nixpkgs with aliases enabled (pull_request_target)

```
  nix --experimental-features 'nix-command flakes' flake check --all-systems --no-build

path '/home/runner/work/nixpkgs/nixpkgs' does not contain a 'flake.nix', searching up
error: could not find a flake.nix file
```

It looks an unrelated issue of this package. Since https://github.com/NixOS/nixpkgs/pull/395520 and fixed in https://github.com/NixOS/nixpkgs/pull/395564
