From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: read memory from envvar
Date: Fri, 10 May 2024 19:52:04 +0000
Message-ID: <303891.c2105186849@nixpkgs.nixlore.dev>
In-Reply-To: <303891@nixpkgs.nixlore.dev>
References: <303891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303891#issuecomment-2105186849
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: overriding whatever command-line allows to override: very much yes

Re: X-: I do not think this applies here, as `NIX_` is used in Nixpkgs to specify the project introducing the variable (X- is not doing any real namespacing, but the RFC explicitly says that creator-namespace is another story). I do sometimes grep `env` output for `NIX_`…

Or do you have a strong preference for no `NIX_` anyway?
