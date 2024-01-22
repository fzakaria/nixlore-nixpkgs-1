From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 14:15:29 +0000
Message-ID: <282034.c1904093373@nixpkgs.nixlore.dev>
In-Reply-To: <282034@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#issuecomment-1904093373
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still wonder where you actually want to save these 300 MB. Is it on slurm servers, compute nodes, or where? Will you not have all kinds of development tools, including gcc, installed, anyway?

As an example, I'm looking to pack mpi-linked programs into singularity images using Nix(pkgs). I'd like to upload the smallest images possible to the cluster, and there's no reason to ship a copy of gcc

EDIT: if you start a thread in the "Files changed" tab instead of posting a comment we can later collapse the whole thread as "resolved"
