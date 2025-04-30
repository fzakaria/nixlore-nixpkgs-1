From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Wed, 30 Apr 2025 19:19:50 +0000
Message-ID: <403098.c2843044538@nixpkgs.nixlore.dev>
In-Reply-To: <403098@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#issuecomment-2843044538
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was intended to add the pythonPackages.libsupermesh only since no other C packages rely on libsupermesh, for now, pythonPackages.libsupermesh is used by pythonPackages.firedrake only.

What's the intersting thing is, mpi in pythonPackages.libsupermesh should be nativeBuildInputs (otherwise, cmake can not find the package mpi) while mpi in libsupermesh is buildInputs,

In my opinion, mpi should be commonly a buildInputs in cmake project. I am curious what's wrong with the pythonPackages.libsupermesh built with backend scikit-build-core.
