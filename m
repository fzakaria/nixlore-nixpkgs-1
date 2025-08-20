From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: use correct Python version
Date: Wed, 20 Aug 2025 03:42:34 +0000
Message-ID: <326044.c3204079298@nixpkgs.nixlore.dev>
In-Reply-To: <326044@nixpkgs.nixlore.dev>
References: <326044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326044#issuecomment-3204079298
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not so much the Python version, it’s the Numpy version. `python3{11,12}Packages.numpy_1` are both broken on staging (or, at least, the commit built by Hydra above, cbe1ad6d28fb24467acef66aa925267394280a7f). `python313Packages.numpy_1` is explicitly listed as unsupported.
