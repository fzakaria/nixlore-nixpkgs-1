From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.mesa
Date: Fri, 26 Jul 2024 03:36:50 +0000
Message-ID: <330057.c2251898876@nixpkgs.nixlore.dev>
In-Reply-To: <330057@nixpkgs.nixlore.dev>
References: <330057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330057#issuecomment-2251898876
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out it is Mesa is using the build platform's `glslang`'s `libSPIRV-Tools.a`
