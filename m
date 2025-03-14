From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addAttrsToDerivation seems broken
Date: Fri, 14 Mar 2025 01:01:20 +0000
Message-ID: <306953.c2723054742@nixpkgs.nixlore.dev>
In-Reply-To: <306953@nixpkgs.nixlore.dev>
References: <306953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306953#issuecomment-2723054742
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any workaround for this? 

@SomeoneSerge your solution doesn't work, the only reason it might have worked for you is because you used the wrong attribute name (`NIX_COMPILE_CFLAGS` instead of `NIX_CFLAGS_COMPILE`).
