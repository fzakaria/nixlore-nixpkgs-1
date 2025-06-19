From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tbb_{2022,2021,2020}: 2022.0.0 -> 2022.1.0; 2021.11.0 -> 2021.13.0; 2020.3 -> 2020.3.3; shorten name; move to by-name; disable manifold failing test for openscad-unstable
Date: Thu, 19 Jun 2025 14:27:52 +0000
Message-ID: <402480.c2988295946@nixpkgs.nixlore.dev>
In-Reply-To: <402480@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480#issuecomment-2988295946
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Packages directly affected by the changes:
> 
> @ofborg build kaminpar mold openscad-unstable openvino tiledb prusa-slicer autotier bambu-studio cabinpkg libblake3 libloot manifold naja orca-slicer pdf4qt salmon scipopt-papilo scipopt-scip supercell-wx ueberzugpp embree
> 
> osrm-backend fails to build on master too

Are these builds still pending? I don't know much about ofborg so I'm not sure what it's doing. I see logs for some of these but looks like not all of them? I don't see any recent activity either.

I am able to successfully build all of the mentioned packages from this branch locally on x86_64-linux though, except `osrm-backend` which you also mention (and I can confirm) is failing on master.

@Ericson2314 Can we merge this?
