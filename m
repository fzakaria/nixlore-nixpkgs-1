From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.lightgbm: 4.1.0 -> 4.2.0; fix build on linux
Date: Sat, 30 Dec 2023 08:35:34 +0000
Message-ID: <277681.c1872483582@nixpkgs.nixlore.dev>
In-Reply-To: <277681@nixpkgs.nixlore.dev>
References: <277681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277681#issuecomment-1872483582
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277681` at 70f1e03e run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.shap <https://gist.github.com/natsukium/fad4491b965d8d5dc496a31a877af0cd>
- python311Packages.shap <https://gist.github.com/natsukium/bc985f0f023ac07e4cf67991a5c839bd>

  2 packages built successfully:

- python310Packages.lightgbm
- python311Packages.lightgbm

--------

Result of `nixpkgs-review pr 277681` at 70f1e03e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.shap <https://gist.github.com/natsukium/96a49161a184af44e22506b9babe8b16>
- python311Packages.shap <https://gist.github.com/natsukium/c3dba6752bf8cb1001432a87295a836a>

  2 packages built successfully:

- python310Packages.lightgbm
- python311Packages.lightgbm

--------

Result of `nixpkgs-review pr 277681 --extra-nixpkgs-config '{ cudaSupport = true; }'` at 70f1e03e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.shap <https://gist.github.com/natsukium/f663bca8901c2920eb118e525583a1ad>
- python311Packages.shap <https://gist.github.com/natsukium/23898e417b19f91258ea07323cfcc61c>

  2 packages built successfully:

- python310Packages.lightgbm
- python311Packages.lightgbm
