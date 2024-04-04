From: "pagusupu" <pagusupu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: localsend-rs
Date: Thu, 04 Apr 2024 21:21:11 +0000
Message-ID: <300784.c2038247973@nixpkgs.nixlore.dev>
In-Reply-To: <300784@nixpkgs.nixlore.dev>
References: <300784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300784#issuecomment-2038247973
X-GitHub-Login: pagusupu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at the derivations for both stable and unstable the stable version is using fetchurl to get the appimage while unstable is using fetchfromgithub. from what i can tell the binary is called `localsend_app` but was being changed to `localsend` on stable, which seems like it might still be the case with darwin unstable
