From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix building with llvm
Date: Thu, 15 Aug 2024 05:10:50 +0000
Message-ID: <330785.c2290635003@nixpkgs.nixlore.dev>
In-Reply-To: <330785@nixpkgs.nixlore.dev>
References: <330785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330785#issuecomment-2290635003
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, I assume spirv-tools was propagated by glslang before?

Basically, glslang copies spirv-tools source code to build the spirv-tools libs. Idk why spirv-tools does this but since it's the same code, literally copied from the spirv-tools derivation into glslang's, it won't break anything.
