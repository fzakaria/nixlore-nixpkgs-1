From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: non-deterministic java apps
Date: Thu, 21 Mar 2024 13:39:28 +0000
Message-ID: <278518.c2012335664@nixpkgs.nixlore.dev>
In-Reply-To: <278518@nixpkgs.nixlore.dev>
References: <278518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278518#issuecomment-2012335664
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new thing I discovered was the existance of `.jmod` files and they can also have some non-determinism. They are not just plain `.jar` files, they are a differnet format.
`strip-nondeterminism` supports patching these files.
AFAICT they are present inside every `jdk` since `jdk9`, but those seem to be mostly deterministic (though I only checked the latest `jdk`)
