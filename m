From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.jaconv + python312Packages.macfsevents: fix data_files conflict
Date: Mon, 10 Feb 2025 12:56:37 +0000
Message-ID: <375046.c2647911147@nixpkgs.nixlore.dev>
In-Reply-To: <375046@nixpkgs.nixlore.dev>
References: <375046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375046#issuecomment-2647911147
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 375046`
> 
> ### `aarch64-darwin`
> ⏩ 6 packages marked as broken and skipped:
> ❌ 10 packages failed to build:
> * python313Packages.doit
> * python313Packages.doit-py
> * python313Packages.doit-py.dist
> * python313Packages.doit.dist
> * python313Packages.macfsevents
> * python313Packages.macfsevents.dist
> * python313Packages.nikola
> * python313Packages.nikola.dist
> * python313Packages.pydevtool
> * python313Packages.pydevtool.dist
> 
> ✅ 28 packages built:

The 10 failing `python313Packages.…` aarch64-darwin builds are all also failing on current master according to `hydra-check`, so they should not be related to the changes of this PR.
