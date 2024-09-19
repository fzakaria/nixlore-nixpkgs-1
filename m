From: "sjmonson" <sjmonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] system76-power & system76-scheduler: pkgs.linuxPackages -> pkgs
Date: Thu, 19 Sep 2024 16:12:31 +0000
Message-ID: <342921.c2361444520@nixpkgs.nixlore.dev>
In-Reply-To: <342921@nixpkgs.nixlore.dev>
References: <342921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342921#issuecomment-2361444520
X-GitHub-Login: sjmonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is the latter. When you put a package in ‘linuxPackages’ you get a version for every kernel. That makes sense if the package builds a dkms module or depends on specific kernels. Neither of these packages have that problem.
