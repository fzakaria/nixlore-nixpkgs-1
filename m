From: "sxmair" <sxmair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Wed, 09 Jul 2025 05:21:35 +0000
Message-ID: <421200.c3051157098@nixpkgs.nixlore.dev>
In-Reply-To: <421200@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#issuecomment-3051157098
X-GitHub-Login: sxmair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Prince213 could you clarify further on this? 

> How should be program be run? It seems stuck on my x86_64-linux machine when running `jib --version`.
> 
> It's recommended that you add some tests, at least a `versionCheckHook`.

If `jib --version` hangs, it may not be suitable for `versionCheckHook`.

Could you help check if `jib help` or `jib --help` exits cleanly on your setup? If so, we can use that for `versionCheckHook`. If those hang too, would it be acceptable to skip `versionCheckHook` in this case, or is there an alternative you recommend? I am unable to run the builds locally on my end and thus, would sincerely appreciate it if you're able to assist with this. 

Thank you!
