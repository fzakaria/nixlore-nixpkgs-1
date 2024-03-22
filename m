From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: refactor rust programs to remove dependancy on pkg-config
Date: Fri, 22 Mar 2024 23:16:16 +0000
Message-ID: <297610.c2016091527@nixpkgs.nixlore.dev>
In-Reply-To: <297610@nixpkgs.nixlore.dev>
References: <297610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297610#issuecomment-2016091527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it could potentially be used by rust crates to speed up the build process a moderate amount.

On what is this based? Is pkg-config that slow? Or did you benchmark this?

Also does this impact cross compilation?
