From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove `refs/tags/` from github release `meta.changelog`
Date: Tue, 05 Nov 2024 10:53:33 +0000
Message-ID: <353000.c2456853241@nixpkgs.nixlore.dev>
In-Reply-To: <353000@nixpkgs.nixlore.dev>
References: <353000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353000#issuecomment-2456853241
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I left forgejo with `lib.removePrefix` since `rev` is provided as an input to `callPackage`

`version` is used and required in multiple places in this internal abstraction (`generic.nix`) of Forgejo.
Please change it to `v${version}`, just like you did with all the other packages.

Thanks :)
