From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions does not evaluate pkgsLLVMLibc
Date: Mon, 03 Feb 2025 20:27:08 +0000
Message-ID: <379083.c2632003190@nixpkgs.nixlore.dev>
In-Reply-To: <379083@nixpkgs.nixlore.dev>
References: <379083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379083#issuecomment-2632003190
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case OfBorg would have evaluated pkgsLLVMLibc.stdenv.aarch64-linux and caught it.
