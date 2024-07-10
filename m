From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix css issue with patch file
Date: Wed, 10 Jul 2024 08:08:15 +0000
Message-ID: <326040.c2219833098@nixpkgs.nixlore.dev>
In-Reply-To: <326040@nixpkgs.nixlore.dev>
References: <326040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326040#issuecomment-2219833098
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, something is not right, it fails to build, ~~maybe the css has changed between bruno versions 1.20.0 (this is used on your previous PR) and 1.20.1?~~:

```
bruno> Running phase: patchPhase
bruno> applying patch /nix/store/zbbrjikfvs2vb48b19y7h0b04ix53an9-scroll-width-fix.patch
bruno> patching file packages/bruno-app/src/globalStyles.js
bruno> Reversed (or previously applied) patch detected!  Assume -R? [n] 
bruno> Apply anyway? [n] 
bruno> Skipping patch.
bruno> 1 out of 1 hunk ignored -- saving rejects to file packages/bruno-app/src/globalStyles.js.rej
```
