From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: pass nativeBuildInputs to npmDeps (for patch phase)
Date: Wed, 02 Apr 2025 18:41:22 +0000
Message-ID: <383683.c2773405595@nixpkgs.nixlore.dev>
In-Reply-To: <383683@nixpkgs.nixlore.dev>
References: <383683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383683#issuecomment-2773405595
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.. then again, builsNpmPackage is already a mess. I think this would better be solved by something like `extraFetchNpmDepsArgs`. But I don't want to re-engineer/adopt buildNpmPackage, soo https://github.com/NixOS/nixpkgs/pull/395547
