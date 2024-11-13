From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin cross `pkgsBuildBuild`/`pkgsBuildHost` evaluation regression
Date: Wed, 13 Nov 2024 13:25:09 +0000
Message-ID: <355622.c2473615767@nixpkgs.nixlore.dev>
In-Reply-To: <355622@nixpkgs.nixlore.dev>
References: <355622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355622#issuecomment-2473615767
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened https://github.com/NixOS/nixpkgs/pull/355667 to revert, but it’s technically a breaking change for 24.11, so it presumably needs approval for backporting.
