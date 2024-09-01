From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Sun, 01 Sep 2024 04:30:12 +0000
Message-ID: <305146.c2323161936@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2323161936
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think at this point, it would be good to track the dependents on LLVM for each version. Then find which has the least amount of dependents, we can probably work from there to track which versions should have work done to be removed and which ones should be deprecated. Ideally, we should have like supported 5 in total (excluding git).
