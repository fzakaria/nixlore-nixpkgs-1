From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.60.0 -> 2.61.0
Date: Tue, 11 Jun 2024 23:00:08 +0000
Message-ID: <319129.r2111587437@nixpkgs.nixlore.dev>
In-Reply-To: <319129@nixpkgs.nixlore.dev>
References: <319129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319129#pullrequestreview-2111587437
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
shows usage

```
[nix-shell:~/.cache/nixpkgs-review/pr-319129]$ ./results/azure-cli/bin/az --help

Group
    az
 ....
```

Thanks @katexochen for helping maintain this monstrosity I made. Really need to come up with a "easy to generate + small overlay for manual fixes" paradigm to make maintenance less manual.

Still working on getting my commit access back after  [I was banned for 6 weeks over having the wrong viewpoints](https://discourse.nixos.org/t/why-was-jon-ringer-banned-from-github/44114/23).

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
