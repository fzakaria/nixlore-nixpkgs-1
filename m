From: "amosbird" <amosbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Thu, 07 Jul 2016 03:49:07 +0000
Message-ID: <327854.c2232712828@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2232712828
X-GitHub-Login: amosbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I add a post install hook that change all RUNPATH to RPATH? I have customized toolchain that relies on `LD_LIBRARY_PATH` while I still want to use binaries from nix-env like cmake and ninja.
