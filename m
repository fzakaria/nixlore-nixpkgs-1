From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: fix and clean up multiplex builder package selection logic
Date: Sun, 11 May 2025 14:44:41 +0000
Message-ID: <405707.c2869907230@nixpkgs.nixlore.dev>
In-Reply-To: <405707@nixpkgs.nixlore.dev>
References: <405707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405707#issuecomment-2869907230
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry that was unclear, I meant something like `broken = config.cudaSupport && (<existing arguments OR’d together>)`.

Although, I’ll also see if there’s a simple way to have some sort of placeholder attribute in the CUDA package sets when none of the manifest entries correspond to the Nix system doing evaluation.
