From: "raiford" <raiford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.12.2 -> 0.12.8
Date: Fri, 09 Feb 2024 21:37:48 +0000
Message-ID: <275071.c1936638011@nixpkgs.nixlore.dev>
In-Reply-To: <275071@nixpkgs.nixlore.dev>
References: <275071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275071#issuecomment-1936638011
X-GitHub-Login: raiford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KiaraGrouwstra Awesome thanks!  I just tested it via `nixpkgs-review` and it works for me

```
[nix-shell:~/.cache/nixpkgs-review/pr-275071-1]$ signal-cli --version
signal-cli 0.12.8

[nix-shell:~/.cache/nixpkgs-review/pr-275071-1]$ signal-cli listAccounts
Number: +XXXXXXXXXX

```
