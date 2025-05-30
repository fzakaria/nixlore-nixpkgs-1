From: "ophestra" <ophestra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amf-headers: fix hash
Date: Fri, 30 May 2025 18:36:29 +0000
Message-ID: <412287.c2923135771@nixpkgs.nixlore.dev>
In-Reply-To: <412287@nixpkgs.nixlore.dev>
References: <412287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412287#issuecomment-2923135771
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weird. looks like upstream ... retagged this release? https://github.com/GPUOpen-LibrariesAndSDKs/AMF/releases/tag/v1.4.36 tag is from April, but this package was bumped in February.
> 
> @ophestra two comments:
> 
> * convention is to open a branch in your fork, and then PR from that branch, not `master` ([reference](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests))
> * this should likely target nixpkgs `staging` instead of `master` since it results in a ton of rebuilds

Was in a rush to get this merged and building properly. Do you want me to open a new ticket to target staging? It seems like GitHub's UI won't allow me to do this.
