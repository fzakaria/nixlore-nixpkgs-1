From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions does not evaluate pkgsLLVMLibc
Date: Thu, 06 Feb 2025 03:21:22 +0000
Message-ID: <379083.c2638734714@nixpkgs.nixlore.dev>
In-Reply-To: <379083@nixpkgs.nixlore.dev>
References: <379083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379083#issuecomment-2638734714
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until someone fixes this with python packages at least. Than we could potentially have some cross-compilation eval check that runs in parallel to the rest. I don't think we can check all combinations on every pull request, it's a combinatorial explosion.
