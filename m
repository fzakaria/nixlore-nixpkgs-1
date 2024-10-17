From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton*: 3.0.0 -> 3.1.0
Date: Thu, 17 Oct 2024 08:48:46 +0000
Message-ID: <349159.c2418940024@nixpkgs.nixlore.dev>
In-Reply-To: <349159@nixpkgs.nixlore.dev>
References: <349159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349159#issuecomment-2418940024
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > GPU: 1x H100
> 
> Maybe we should consider marking tests with a grading of "system features", e.g. based on vram size (e.g. `"cuda-80gb"`). We're not doing that yet because there would be many orthogonal dimensions, like cuda capabilities. An alternative is to hard-code GPU names for derivations where it matters

in my [nix-ai](https://git.wavelens.io/public/nix-ai) project, I'm using hard-coded GPU names. Its not optimal but the best solution I could find.
