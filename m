From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ipython-genutils: remove nose test dependency
Date: Sat, 29 Jun 2024 16:44:32 +0000
Message-ID: <323410.c2198257512@nixpkgs.nixlore.dev>
In-Reply-To: <323410@nixpkgs.nixlore.dev>
References: <323410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323410#issuecomment-2198257512
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only really care about Sage and Sage 10.3 already removed `nbclassic` support in https://github.com/sagemath/sage/pull/36129, so I'm fine with closing this PR (I'm removing the dependency in #323426). However, note that `jupyterhub` includes `nbclassic` in its `nativeCheckInputs`, so there might still be some value in importing the openSUSE patch. Note also that `nbclassic` is only used [for a single test](https://github.com/jupyterhub/jupyterhub/blob/01aeb84a130a4c34b04f6e20673a74f166212ff2/jupyterhub/tests/test_singleuser.py#L422) there.
