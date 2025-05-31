From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.gfortran
Date: Sat, 31 May 2025 20:42:40 +0000
Message-ID: <374950.c2925708757@nixpkgs.nixlore.dev>
In-Reply-To: <374950@nixpkgs.nixlore.dev>
References: <374950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374950#issuecomment-2925708757
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 roped me into redoing GCC, that redesigned GCC (known as GCC NG) has gfortran and it builds fine. Once we have GCC NG in nixpkgs and we're using it for gfortran, we can close this issue.
