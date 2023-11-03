From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: avoid using unspliced dependency
Date: Fri, 03 Nov 2023 09:46:53 +0000
Message-ID: <265162.c1792137207@nixpkgs.nixlore.dev>
In-Reply-To: <265162@nixpkgs.nixlore.dev>
References: <265162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265162#issuecomment-1792137207
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `stdenv` is spliced, but `stdenv.cc` is not, so we can't use the
> latter in dependencies.

I'm a bit confused what you mean by this — are you saying `buildPackages.stdenv.cc` wasn't getting us what we expected?  Should it just have been `pkgsBuildBuild.stdenv.cc`, since it was in `depsBuildBuild`?
