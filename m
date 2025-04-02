From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: pass nativeBuildInputs to npmDeps (for patch phase)
Date: Wed, 02 Apr 2025 17:54:36 +0000
Message-ID: <383683.c2773306465@nixpkgs.nixlore.dev>
In-Reply-To: <383683@nixpkgs.nixlore.dev>
References: <383683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383683#issuecomment-2773306465
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said here: https://github.com/NixOS/nixpkgs/pull/395458#issuecomment-2772483531

Maybe we could go for disabling configurePhase for npmDeps? And maybe hooks for buildPhase while we're at it?

I think that would make sense for npmDeps, because conceptually, that shares the default build cycle only up to patchPhase ..
