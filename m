From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 21 Dec 2023 01:49:17 +0000
Message-ID: <273740.r1791989749@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#pullrequestreview-1791989749
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current wrapper is the best solution for now. Nits: I would like `Tex` to be `tex` or `TeX`. Otherwise, I think it's good to go! I am running `nixpkgs-review`.

Also, I think it would be easier for other people to review by starting a new PR and closing this one. What do you think? This PR can then be a place to track the downstream changes if the `--web-bundle` update finally works out in the upstream.

**Update:** Result of `nixpkgs-review pr 273740` run on x86_64-linux [(details)](https://github.com/bryango/nix-build-action/actions/runs/7204404228/job/19845995799)

  4 packages built:

- biber-for-tectonic
- biber-for-tectonic.devdoc
- tectonic
- tectonic-unwrapped
