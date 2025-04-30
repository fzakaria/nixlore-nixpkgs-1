From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Wed, 30 Apr 2025 19:53:25 +0000
Message-ID: <403098.c2843119347@nixpkgs.nixlore.dev>
In-Reply-To: <403098@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#issuecomment-2843119347
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The difference between the Python module and the shared object is that Python packages have `strictDeps = true;`

nice catch, i also use mpi as nativeBuildInputs in petsc package with stritDeps enabled 
https://github.com/NixOS/nixpkgs/blob/46e634be05ce9dc6d4db8e664515ba10b78151ae/pkgs/by-name/pe/petsc/package.nix#L123

The bin wrapper mpiexec mpicc mpicxx is needed to find where mpi library locate in.
