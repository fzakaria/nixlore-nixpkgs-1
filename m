From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.31.7 -> 4.0.2
Date: Sat, 31 May 2025 05:31:19 +0000
Message-ID: <411837.c2924357191@nixpkgs.nixlore.dev>
In-Reply-To: <411837@nixpkgs.nixlore.dev>
References: <411837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411837#issuecomment-2924357191
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think some packages will fail to build with cmake4 for now, e.g. openscad and lib3mf (https://github.com/openscad/openscad/issues/5940)

Maybe it makes more sense to make it a separate package, e.g. cmake4?
