From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin cross `pkgsBuildBuild`/`pkgsBuildHost` evaluation regression
Date: Wed, 13 Nov 2024 12:55:14 +0000
Message-ID: <355622.c2473542696@nixpkgs.nixlore.dev>
In-Reply-To: <355622@nixpkgs.nixlore.dev>
References: <355622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355622#issuecomment-2473542696
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably due to setting `NIX_DONT_SET_RPATH_FOR_TARGET` when Darwin is the target platform. There’s been talk of reverting it due to the negative impact it’s having.
