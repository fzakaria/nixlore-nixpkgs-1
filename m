From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] prrte/pmix: major updates
Date: Sun, 06 Jul 2025 07:18:37 +0000
Message-ID: <411370.c3041075328@nixpkgs.nixlore.dev>
In-Reply-To: <411370@nixpkgs.nixlore.dev>
References: <411370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411370#issuecomment-3041075328
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for commenting @qbisi. Indeed knowing how to skip the failing mpi4py tests is nice. However I tried it and still got many failures - just like before. I still pushed this change for you and others to see what I tried.

I'm not sure what is the idea you are suggesting regarding `SOURCE_DATE_EPOCH`. If the time modification of the files is done by default, and upstream respects that environment variable, what does it matter to which date is that set to? As long as it is constant...

Plus, note that we are still lacking a solution to `nixosTests.slurm` failing. By now, I'm not sure exactly which update broke it - so it might be possible to update 1 or more packages and not break slurm, but I'm not sure.
