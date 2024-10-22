From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Tue, 22 Oct 2024 09:14:12 +0000
Message-ID: <341199.c2428730244@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2428730244
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also what is more performant?

`mergeModules2' = _module: prefix: modules: configs:`
vs
`mergeModules2' = {_module, prefix, modules, configs}: ` 

Because patterns are extendable with new arguments without breaking backwards compatibility.
