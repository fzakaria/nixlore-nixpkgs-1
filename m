From: "km-clay" <km-clay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amdvlk
Date: Tue, 15 Oct 2024 22:28:23 +0000
Message-ID: <348903.c2415279390@nixpkgs.nixlore.dev>
In-Reply-To: <348903@nixpkgs.nixlore.dev>
References: <348903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348903#issuecomment-2415279390
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to be related to the hardware.amdgpu.amdvlk attribute set, disabling it allowed my config to rebuild. Currently testing it
with amdgpu.amdvlk.support32Bit enabled, will report results

edit:
It fails to build even with the 32-bit support enabled
