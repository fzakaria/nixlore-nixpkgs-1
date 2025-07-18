From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lisp-modules: import quicklisp dist 2025-06-22
Date: Fri, 18 Jul 2025 22:30:40 +0000
Message-ID: <424897.c3090997198@nixpkgs.nixlore.dev>
In-Reply-To: <424897@nixpkgs.nixlore.dev>
References: <424897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424897#issuecomment-3090997198
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am somewhat wary due to the combination of three factors:
* apparently Hydra has noticeable per-package-built overhead in the non-parallel part
* most of the lisp packages we have are not too bad to build locally
* we don't know how much usage this will get 

Maybe checking that top-100 gets enabled is natural, but I am not sure if top-1000 is worth it. 

Or maybe a thread on Discourse to ask what people miss?

The current state looks good to me, should I merge it?
