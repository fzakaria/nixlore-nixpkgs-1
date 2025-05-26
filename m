From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmw: fix missing collada model file parsing
Date: Mon, 26 May 2025 08:44:31 +0000
Message-ID: <339058.c2908984369@nixpkgs.nixlore.dev>
In-Reply-To: <339058@nixpkgs.nixlore.dev>
References: <339058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339058#issuecomment-2908984369
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we, like, not?
https://github.com/openscenegraph/OpenSceneGraph/blob/2e4ae2ea94595995c1fc56860051410b0c0be605/CMakeModules/FindCOLLADA.cmake#L226-L227

I'd rather just delete collada support from our openscenegraph. That would also mean we could remove `pcre` from our `openscenegraph`, which has been EOL for a long time, see also https://github.com/NixOS/nixpkgs/issues/356387.
