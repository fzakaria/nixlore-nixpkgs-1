From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prrte: fix to make multi-node openmpi jobs work out-of-the-box
Date: Sat, 01 Feb 2025 16:53:03 +0000
Message-ID: <377967.c2629025497@nixpkgs.nixlore.dev>
In-Reply-To: <377967@nixpkgs.nixlore.dev>
References: <377967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377967#issuecomment-2629025497
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never tried to upstream any ideas/patches with openmpi etc. That there is no clear error is of course not great.

However, patching in the store path may seem very intrusive, but is IMHO the most reliable option here (note that this only sets the default value to the store path). 
Configuring integrations with MPI and Slurm can get very messy and tricky to debug. 
Even with a proper "prted" not found error it would take some digging to fix the error.
