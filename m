From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bytecode: 0.16.0 -> 0.16.1
Date: Wed, 12 Mar 2025 11:36:19 +0000
Message-ID: <376343.r2678097419@nixpkgs.nixlore.dev>
In-Reply-To: <376343@nixpkgs.nixlore.dev>
References: <376343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376343#pullrequestreview-2678097419
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

now that https://github.com/NixOS/nixpkgs/pull/388956 is merged the dependencies build:

```
15 packages built:
inkcut inkcut.dist inkscape-extensions.inkcut python312Packages.bytecode python312Packages.bytecode.dist python312Packages.enaml python312Packages.enaml.dist python312Packages.enamlx python312Packages.enamlx.dist python313Packages.bytecode python313Packages.bytecode.dist python313Packages.enaml python313Packages.enaml.dist python313Packages.enamlx python313Packages.enamlx.dist
```

I can't test inkcut with hardware right now, but I think we can merge this.

Reviewed-by: raboof <raboof@users.noreply.github.com>
