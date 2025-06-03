From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] openscad-unstable: disable failing tests due to manifold update
Date: Tue, 03 Jun 2025 16:27:16 +0000
Message-ID: <413621.c2936218668@nixpkgs.nixlore.dev>
In-Reply-To: <413621@nixpkgs.nixlore.dev>
References: <413621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413621#issuecomment-2936218668
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it failed three tests: `render-amf-manifold_bad-stl-pcbvicebar`, `render-amf-manifold_bad-stl-tardis`, `render-view-edges-manifold_render-preserve-colors`. `issue1105` is not failing on my side.

The last one is arguably not a failure, just a different triangulation. I will discuss with upstream.
