From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Fri, 18 Jul 2025 16:28:03 +0000
Message-ID: <424782.c3090008025@nixpkgs.nixlore.dev>
In-Reply-To: <424782@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#issuecomment-3090008025
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `git bisect` says that this broke `python3Packages.imageio`.
> 
> Could you share the error message? I guess there might be some typos.

It fails with a lot of these:

```
E               RuntimeError: Cache directory is corrupt. Delete `.test_images` at project root.
```

Full log: https://logpaste.com/EtJszpL3
