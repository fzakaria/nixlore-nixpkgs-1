From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: remove "v" prefix in version
Date: Mon, 10 Feb 2025 22:58:53 +0000
Message-ID: <380998.c2649446299@nixpkgs.nixlore.dev>
In-Reply-To: <380998@nixpkgs.nixlore.dev>
References: <380998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380998#issuecomment-2649446299
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found that there are multiple other packages that have it, but most of them are auto-generated such as lisp-modules imported and coq-modules contribs. Probably better to do these ones in a separate PR, if possible to change
