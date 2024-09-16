From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.22.6 -> 0.23.0
Date: Mon, 16 Sep 2024 14:12:24 +0000
Message-ID: <337867.c2353045052@nixpkgs.nixlore.dev>
In-Reply-To: <337867@nixpkgs.nixlore.dev>
References: <337867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337867#issuecomment-2353045052
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs found out that:

```
3 packages failed to build:
emacsPackages.clingo-mode emacsPackages.phpinspect supercollider_scel
```

in this PR.

Could you please double-check what is the status of these packages on the master branch?
