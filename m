From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eigenpy: clean & fix hash
Date: Tue, 16 Apr 2024 19:09:59 +0000
Message-ID: <304607.c2059759268@nixpkgs.nixlore.dev>
In-Reply-To: <304607@nixpkgs.nixlore.dev>
References: <304607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304607#issuecomment-2059759268
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 304607` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python311Packages.crocoddyl
- python311Packages.example-robot-data
- python311Packages.hpp-fcl
- python311Packages.hpp-fcl.dev
- python311Packages.hpp-fcl.doc
- python311Packages.pinocchio
- python312Packages.crocoddyl
- python312Packages.example-robot-data
- python312Packages.hpp-fcl
- python312Packages.hpp-fcl.dev
- python312Packages.hpp-fcl.doc
- python312Packages.pinocchio

  6 packages built:

- python311Packages.eigenpy
- python311Packages.eigenpy.dev
- python311Packages.eigenpy.doc
- python312Packages.eigenpy
- python312Packages.eigenpy.dev
- python312Packages.eigenpy.doc
