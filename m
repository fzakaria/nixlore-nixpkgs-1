From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tbb_{2022,2021,2020}: 2022.0.0 -> 2022.1.0; 2021.11.0 -> 2021.13.0; 2020.3 -> 2020.3.3; shorten name; move to by-name; disable manifold failing test for openscad-unstable
Date: Wed, 18 Jun 2025 09:00:52 +0000
Message-ID: <402480.c2983315618@nixpkgs.nixlore.dev>
In-Reply-To: <402480@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480#issuecomment-2983315618
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages directly affected by the changes:

- for tbb_2022

@ofborg build kaminpar
@ofborg build mold
@ofborg build openscad-unstable
@ofborg build openvino
@ofborg build papilo
@ofborg build tiledb
@ofborg build python3Packages.scipp

- for tbb_2021

@ofborg build prusa-slicer
@ofborg build autotier
@ofborg build bambu-studio
@ofborg build cabinpkg
@ofborg build libblake3
@ofborg build libloot
@ofborg build manifold
@ofborg build naja
@ofborg build orca-slicer
@ofborg build pdf4qt
@ofborg build salmon
@ofborg build scipopt-papilo
@ofborg build scipopt-scip
@ofborg build supercell-wx
@ofborg build ueberzugpp

- for tbb_2020

@ofborg build embree

osrm-backend fails to build on master too
