From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.import-expression: 1.1.4 -> 1.1.5
Date: Sun, 26 May 2024 12:48:29 +0000
Message-ID: <314735.c2132209026@nixpkgs.nixlore.dev>
In-Reply-To: <314735@nixpkgs.nixlore.dev>
References: <314735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314735#issuecomment-2132209026
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, if you wouldn't mind, could you update the `nativeBuildInputs` and `propagatedBuildInputs` field names to `build-system` and `dependencies` respectively, the Python wrapper was recently updated to have clearer naming on where deps go.

https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-function
https://github.com/NixOS/nixpkgs/pull/271597
