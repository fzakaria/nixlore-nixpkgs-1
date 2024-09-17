From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: use finalAttrs.finalPackage in testers.testVersion
Date: Tue, 17 Sep 2024 03:27:00 +0000
Message-ID: <342431.c2354431969@nixpkgs.nixlore.dev>
In-Reply-To: <342431@nixpkgs.nixlore.dev>
References: <342431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342431#issuecomment-2354431969
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how we can handle cases like these where we have to use this `rec`ursive technique.

https://github.com/NixOS/nixpkgs/blob/a2cad4db0b6d352c0bc484f82e48c445f8092778/pkgs/by-name/ze/zed-editor/package.nix#L248
