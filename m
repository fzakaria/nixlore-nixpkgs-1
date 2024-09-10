From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Tue, 10 Sep 2024 16:42:19 +0000
Message-ID: <341043.c2341457208@nixpkgs.nixlore.dev>
In-Reply-To: <341043@nixpkgs.nixlore.dev>
References: <341043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341043#issuecomment-2341457208
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The weird thing is that when I build without pinning to this specific commit hash, the registry points to
```
Revision:      5775c2583f1801df7b790bf7f7d710a19bac66f4
Last modified: 2024-09-10 03:32:08
```

Which is also having the 2024.08.17 update. This one rebuilds fine, but pinning the version to https://github.com/NixOS/nixpkgs/commit/28e9b6d60ffd048dbbfbce525f8ab5bd726a22c3 makes things fail. And I cannot think of why cccl is causing a problem here, considering we already pinned the source version of cccl and will not be affected by other changes to the cccl package in nixpkgs...
