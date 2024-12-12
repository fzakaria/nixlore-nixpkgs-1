From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.8.1
Date: Thu, 12 Dec 2024 12:02:57 +0000
Message-ID: <358215.c2538713489@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215#issuecomment-2538713489
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of days ago, I did test if this PR can be easily updated to build the [`2.9.0-alpha1`](https://github.com/prusa3d/PrusaSlicer/releases), but it failed with some boost related error. Unfortunately I lost the build-log and haven't had time yet to look into this matter.
My thinking was to possibly add a `prusa-slicer-alpha/beta` package, as they tend to have pretty long running pre-release phases and usually come with a lot of interesting new features.
That said, if we want to add this package, I would say merge this PR as is, and address the boost patch in the `preview` package.
