From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 06 Jul 2024 11:25:45 +0000
Message-ID: <272380.c2211743166@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2211743166
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running `nixpkgs-review` on aarch64-darwin and x86_64-linux for hopefully one last run. The Linux run should be completing shortly, but the mac run may take a while longer, since it's running on an older M1 Mac Mini. The Linux one has an unrelated breakage in `fdroidserver-unstable` apparently. (Seems like `buildPythonPackage` may be broken for `format = "setuptools"`.)
