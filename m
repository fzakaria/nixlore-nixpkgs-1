From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sun, 09 Jun 2024 22:54:36 +0000
Message-ID: <317900.c2156825180@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2156825180
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is the default make target that nix runs?
> 
> Just the _default_ target, as if running make with no arguments.

The correct location is https://github.com/JuliaLang/julia/blob/v1.9.4/contrib/codesign.sh, github search only works with the master branch. Does this also affect 1.10?
