From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Fri, 01 Aug 2025 04:35:57 +0000
Message-ID: <375431.c3142140365@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-3142140365
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is 1/2 of what you need, you need to override `llvm` and add the patch there.
