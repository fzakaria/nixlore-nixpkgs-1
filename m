From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: 1.2.2 -> 1.2.3
Date: Sun, 07 Apr 2024 23:21:20 +0000
Message-ID: <292960.c2041642142@nixpkgs.nixlore.dev>
In-Reply-To: <292960@nixpkgs.nixlore.dev>
References: <292960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292960#issuecomment-2041642142
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this fix python312? https://hydra.nixos.org/build/255593341

@ofborg build python312Packages.catboost python312Packages.catboost.passthru.tests
