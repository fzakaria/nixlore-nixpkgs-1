From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.withPackages: do not override .out, .all attributes
Date: Sun, 31 Mar 2024 13:15:49 +0000
Message-ID: <296751.c2028721215@nixpkgs.nixlore.dev>
In-Reply-To: <296751@nixpkgs.nixlore.dev>
References: <296751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296751#issuecomment-2028721215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be related to nix shell not working?

``` 
 ➜ nix shell nixpkgs#texliveMedium
error: path '«unknown»/nix/store/567f3f6bkiwwc9kiys6xnnk67msyvdj3-texlive-2023-env-man' is a symlink
```
