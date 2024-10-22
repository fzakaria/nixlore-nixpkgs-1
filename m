From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow: When using docker and enabling tracing, processes fail within the docker containers due to paths to /nix/store/bash
Date: Tue, 22 Oct 2024 06:47:12 +0000
Message-ID: <350183.c2428392608@nixpkgs.nixlore.dev>
In-Reply-To: <350183@nixpkgs.nixlore.dev>
References: <350183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350183#issuecomment-2428392608
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stianlagstad Thank you for the detailed report. I vaguely remember that I had looked into the traced-scenario and that something was problematic but I must have lost attention. Sorry about that. I'll have a look into this.

Please don't apologize! Thank you again for the good work in https://github.com/NixOS/nixpkgs/pull/339197 :100: 

I'm trying myself to iterate on a modified `postPatch`, but so far I have not been successful. I'm considering writing a PR for the nextflow repository instead, so that we can avoid the hardcoded `/bin/bash` strings there.

Update: I've created an issue for this on the nextflow side: https://github.com/nextflow-io/nextflow/issues/5420
