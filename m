From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv: cannot run 32 bit binary, misses /lib/ld-linux.so.2
Date: Wed, 23 Apr 2025 08:08:08 +0000
Message-ID: <400908.c2823426800@nixpkgs.nixlore.dev>
In-Reply-To: <400908@nixpkgs.nixlore.dev>
References: <400908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400908#issuecomment-2823426800
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't particularly matter, glibc_multi is the multibit-aware version, the new tooling will figure out where to put it anyway.
