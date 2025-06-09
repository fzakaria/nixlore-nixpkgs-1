From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup-hooks: init parallelRun and parallelMap
Date: Mon, 09 Jun 2025 14:48:12 +0000
Message-ID: <414284.c2956023956@nixpkgs.nixlore.dev>
In-Reply-To: <414284@nixpkgs.nixlore.dev>
References: <414284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414284#issuecomment-2956023956
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe an issue with the lock: https://github.com/NixOS/nixpkgs/pull/414284/files#diff-f7178afd7e5cae4085ebc2e943ef4628533916c00567422adf7c0bffe38a340fR26

The alternative might be flock, but don't know if we have this in this function at our disposal.
