From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.patool: 2.1.1 -> 3.0.0
Date: Sun, 29 Sep 2024 03:26:24 +0000
Message-ID: <344483.c2381089847@nixpkgs.nixlore.dev>
In-Reply-To: <344483@nixpkgs.nixlore.dev>
References: <344483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344483#issuecomment-2381089847
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 344483` at a926bb10 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  :x: 1 package failed to build:

- portmod

  :white_check_mark: 14 packages built:

- bottles
- bottles-unwrapped
- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- patool (python312Packages.patool)
- python311Packages.datalad
- python311Packages.datalad-gooey
- python311Packages.datalad-next
- python311Packages.heudiconv
- python311Packages.patool
- python311Packages.pyunpack
- python312Packages.datalad-next
- python312Packages.heudiconv
- python312Packages.pyunpack

--------

Result of `nixpkgs-review pr 344483` at a926bb10 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :x: 8 packages failed to build:

- datalad <https://gist.github.com/natsukium/e0f3b322af7a72bc982f631cf8f8791b> (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- python311Packages.datalad <https://gist.github.com/natsukium/935374f0a70ed098d2cbcdc126f01710>
- python311Packages.datalad-gooey
- python311Packages.datalad-next
- python311Packages.heudiconv
- python312Packages.datalad-next
- python312Packages.heudiconv

  :white_check_mark: 4 packages built:

- patool (python312Packages.patool)
- python311Packages.patool
- python311Packages.pyunpack
- python312Packages.pyunpack
