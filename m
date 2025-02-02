From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Sun, 02 Feb 2025 20:10:28 +0000
Message-ID: <305146.c2629537464@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2629537464
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #378713 being opened, we'll have 10 LLVM versions. I want us to continue this effort of trimming LLVM versions. Especially with the goal of getting a version which should depend on zero patches. If we can drop old versions, we can remove some patches and start trimming certain things which are applied based on the version.
