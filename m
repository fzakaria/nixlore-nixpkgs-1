From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Wed, 25 Sep 2024 23:06:39 +0000
Message-ID: <305146.c2375424396@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2375424396
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a discussion with @maralorn & @emilazy on the subject of LLVM 12 and GHC. It seems GHC 9.6 is recommended and GHC 9.4.5 could theoretically be bumped to LLVM 13. Been thinking of adding a warning to LLVM 12 for NixOS 24.05 that it will be up for removal and so packages should move away from using it unless we can find any other valid reason to keep it. Imo, if someone wants to use LLVM 12 or a GHC version which depends on LLVM 12 then they should just pull in an old nixpkgs version. 24.05 would be the last without the warning and is in a pretty good state. So any objections to adding a deprecation warning or should we still keep LLVM 11 around? If we still want to keep it around, how long should we keep it for?
