From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 04 Apr 2024 19:00:48 +0000
Message-ID: <301416.r1980870659@nixpkgs.nixlore.dev>
In-Reply-To: <301416@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#pullrequestreview-1980870659
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for writing up this documentation @ConnorBaker !

I don't currently have a need for cross-compilation support, so I'm fine continuing to pursue the `cudaPackages` transition, but I propose that we consult with @kmittman to double check that we're not building ourselves into a corner.

@kmittman I'm not sure if you've already been appraised of the cross-compilation work going on here, but tl;dr it looks like cross-compilation doesn't work with the CUDA redistributable packages. We've been investing in migrating away from the runfile-based CUDA towards the redistributables, but this discovery gives us pause. Any insight you may have would be constructive for us and much appreciated!
