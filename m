From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: init at 2024-01-22
Date: Sun, 28 Jan 2024 08:44:17 +0000
Message-ID: <283651.c1913517986@nixpkgs.nixlore.dev>
In-Reply-To: <283651@nixpkgs.nixlore.dev>
References: <283651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283651#issuecomment-1913517986
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c The problem with cccl is that it depends on nvcc, so unless you strip away many of the features as we do with openscad (manifold uses thrust tbb/cpp backend only), we cannot build it without depending on the (unfree) cuda toolkit. I think I will just leave cccl here and wait for #224292.
