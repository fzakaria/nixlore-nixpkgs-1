From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add package simplex-chat
Date: Tue, 12 Dec 2023 13:21:02 +0000
Message-ID: <273238.c1852023806@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238#issuecomment-1852023806
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm blocked at the CI error:
```
error: path '/nix/store/d03ypfswx7kmg74mycdi9va5clf8bxp1-cabal2nix-simplex-chat.drv' is not valid
I/O error:  Failed to run command "nix-instantiate" "--eval" "--json" "--strict" "--readonly-mode" "--restrict-eval" "--show-trace" "--arg" "attrsPath" "/home/runner/work/_temp/.tmpW2u6Gu" "-I" "/home/runner/work/_temp/.tmpW2u6Gu" "--arg" "nixpkgsPath" "/home/runner/work/nixpkgs/nixpkgs" "-I" "/home/runner/work/nixpkgs/nixpkgs" "-I" "/nix/store/66mgigg77v3amlnx5iqzjnm0n4m2fdxz-eval.nix" "/nix/store/66mgigg77v3amlnx5iqzjnm0n4m2fdxz-eval.nix"
```

Locally, I can build and install the package, i.e both of these succeed:
```
# cd /path/to/this/pr/nixpkgs
nix-build . -A simplex-chat
nix-env -f . -i simplex-chat
```
