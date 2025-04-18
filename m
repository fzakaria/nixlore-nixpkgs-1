From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Fri, 18 Apr 2025 13:11:29 +0000
Message-ID: <398828.c2815424706@nixpkgs.nixlore.dev>
In-Reply-To: <398828@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#issuecomment-2815424706
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://src.fedoraproject.org/rpms/libmateweather/blob/rawhide/f/libmateweather.spec
https://gitlab.archlinux.org/archlinux/packaging/packages/libmateweather/-/blob/main/PKGBUILD?ref_type=heads

Neither Arch nor Fedora seem to have issues "just building" it, and i believe both had an unfixed libxml2 wehn last changing `libmateweather`.
