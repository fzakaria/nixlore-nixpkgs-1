From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: circt: incompatible with cmake `find_package`
Date: Sat, 08 Mar 2025 13:39:08 +0000
Message-ID: <388175.c2708290291@nixpkgs.nixlore.dev>
In-Reply-To: <388175@nixpkgs.nixlore.dev>
References: <388175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388175#issuecomment-2708290291
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I contributed to this package, I was unaware of any projects that depended on circt, and I needed only the output in the bin directory. So I did not test any output of the cmake files.
I think it needs some patching like this:
https://github.com/NixOS/nixpkgs/blob/aeafbfae2c765cbe88a67039776a98f97c771856/pkgs/by-name/ci/circt/circt-llvm.nix#L53-L70
I am happy to look into this when I have some time.
