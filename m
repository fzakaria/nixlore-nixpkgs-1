From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: configure nix fmt
Date: Mon, 08 Jul 2024 16:15:51 +0000
Message-ID: <325575.c2214577940@nixpkgs.nixlore.dev>
In-Reply-To: <325575@nixpkgs.nixlore.dev>
References: <325575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325575#issuecomment-2214577940
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this makes sense. I wonder if this is going to be automatically invoked somewhere?

Remaining files to be formatted:
![image](https://github.com/NixOS/nixpkgs/assets/5861043/86961d1e-729e-45ea-a1af-35a4fa83718d)

This can't be used effectively until nixpkgs gets formatted first.

My naive wish: A trusted contributor would nixfmt format nixpkgs fully (in a single PR). We would re-check nixfmt execution. Test in a separate branch in Hydra. If nothing is breaking, as method is working, apply it to all branches. Then, we are done with this annoyance of formatter in reviews. [Worst case it's a single PR revert.] Picture that.
