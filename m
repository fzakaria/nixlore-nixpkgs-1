From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: declare darwin as badPlatform
Date: Mon, 20 Nov 2023 17:49:55 +0000
Message-ID: <268572.r1740378340@nixpkgs.nixlore.dev>
In-Reply-To: <268572@nixpkgs.nixlore.dev>
References: <268572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268572#pullrequestreview-1740378340
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we explain why this is even needed?  AFAIK it's acting transitively
```
$ nix eval -f. --argstr system x86_64-darwin apkg.outPath
error: Package ‘rpm-4.18.1’ in pkgs/tools/package-management/rpm/default.nix:72 is not available on the requested hostPlatform:
```
