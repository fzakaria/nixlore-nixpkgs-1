From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvmPackages*.llvm: Disable checkPhase on powerpc64-linux
Date: Mon, 29 Apr 2024 18:49:35 +0000
Message-ID: <296666.c2083421905@nixpkgs.nixlore.dev>
In-Reply-To: <296666@nixpkgs.nixlore.dev>
References: <296666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296666#issuecomment-2083421905
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It predates the unification via a common LLVM nix file.

Ah, didn't catch that. Saw the pings and review requests.

> is staging needed if no tier-1 platforms get changed?

When there's a major change like commonification which impacts the file tree significantly then probably should go to staging.
