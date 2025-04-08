From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `rev` with `tag`
Date: Tue, 08 Apr 2025 07:17:01 +0000
Message-ID: <396749.c2785472448@nixpkgs.nixlore.dev>
In-Reply-To: <396749@nixpkgs.nixlore.dev>
References: <396749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396749#issuecomment-2785472448
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil @philiptaron @wolfgangwalther Do any of y'all know why the [eval failure caused by this PR](https://github.com/NixOS/nixpkgs/pull/396904) wasn't caught by the eval action? I can reproduce it locally on master by commenting out https://github.com/NixOS/nixpkgs/blob/b2b0718004cc9a5bca610326de0a82e6ea75920b/pkgs/by-name/re/refine/package.nix#L26, if you want to test without dealing with this massive commit.
