From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer: 1.2.2 -> 1.2.4, singularity-ce: 3.11.4 -> 4.0.1
Date: Fri, 10 Nov 2023 19:06:19 +0000
Message-ID: <266628.c1806289823@nixpkgs.nixlore.dev>
In-Reply-To: <266628@nixpkgs.nixlore.dev>
References: <266628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266628#issuecomment-1806289823
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, there's a major version bump for Sylabs's SingularityCE, which brings full support to building and running OCI images instead of the native Apptainer/Singularity SIF images. Has anyone already tested it?

It's also a strong signal that we should prefer definition files to sandboxes or direct mksquasfs when implementing `singularity-tools.buildImage`.
