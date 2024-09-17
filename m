From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: use finalAttrs.finalPackage in testers.testVersion
Date: Tue, 17 Sep 2024 05:39:13 +0000
Message-ID: <342431.c2354571388@nixpkgs.nixlore.dev>
In-Reply-To: <342431@nixpkgs.nixlore.dev>
References: <342431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342431#issuecomment-2354571388
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also `versionCheckHook` which you can simply add to `nativeBuildInputs`.
I think we could consider deprecating `testers.testVersion` in favour of that.
