From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Tue, 11 Feb 2025 12:37:21 +0000
Message-ID: <379406.c2650700579@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#issuecomment-2650700579
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thank you for your tests, maybe we can apply the patch to pflotran which fix the build or wait for next release.
> 
> The patch could proof difficult. I'm not familiar with the internals of PFLOTRAN and the newer versions of Petsc lead to rank mismatches in many arrays. I think it is perfectly fine to break PFLOTRAN for the moment and fix it at the next release. It's not clear yet when the next release will happen and I don't want to hold back the petsc updates.

python313package for petsc4py is not mendatory for now（I used to think it is required to init petsc4py ),also lateset version of petsc does not appeal to me , maybe we can hold up the version till the fixup of pflotran or next major release of petsc.
