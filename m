From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions does not evaluate pkgsLLVMLibc
Date: Tue, 04 Feb 2025 05:03:32 +0000
Message-ID: <379083.c2632886229@nixpkgs.nixlore.dev>
In-Reply-To: <379083@nixpkgs.nixlore.dev>
References: <379083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379083#issuecomment-2632886229
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is pkgsLLVMLibc using cross-compilation? Because we have python package set has this issue that it takes a very large amount memory because of https://github.com/NixOS/nixpkgs/issues/338231#issuecomment-2344490553
I don't think it's feasible to check cross-compilation targets.
