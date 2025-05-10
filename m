From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vtk: 9.2.6 -> 9.4.2
Date: Sat, 10 May 2025 23:02:27 +0000
Message-ID: <385080.c2869189149@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080#issuecomment-2869189149
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated binary vtkProbeOpenGLVersion in vtk 9.4.2 will fail to find libGL.so unless export LD_LIBRARY_PATH=${lib.getLib ligGL}/lib
we need to patchelf on some .so file.
