From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-bootstrap: cmake and zip should be propagatedNativeBuildInputs
Date: Fri, 29 Nov 2024 09:45:46 +0000
Message-ID: <359822.c2507441886@nixpkgs.nixlore.dev>
In-Reply-To: <359822@nixpkgs.nixlore.dev>
References: <359822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359822#issuecomment-2507441886
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont quite get the difference propagatedNativeBuildInputs wont be automatically propagated but I amgined the native in `nativeBuildInputs` referenced the machine which built the package while this will need to run on target machine in a cross-build context (I have crosscompiled only once so I may be completely out of base).

EDIT: and yeah staging
