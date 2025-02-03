From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions does not evaluate pkgsLLVMLibc
Date: Mon, 03 Feb 2025 12:17:22 +0000
Message-ID: <379083.c2630787090@nixpkgs.nixlore.dev>
In-Reply-To: <379083@nixpkgs.nixlore.dev>
References: <379083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379083#issuecomment-2630787090
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do disable aliases but potentially we do not eval all the package sets that ofborg evaluated before. Also ofborg did not evaluated everything.
