From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: procmail aarch64 cross build failure.
Date: Tue, 23 Apr 2024 04:28:01 +0000
Message-ID: <306096.c2071385040@nixpkgs.nixlore.dev>
In-Reply-To: <306096@nixpkgs.nixlore.dev>
References: <306096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306096#issuecomment-2071385040
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it is failing with `boot.binfmt.emulatedSystems = [ "aarch64-linux" ]` set on my build machine. Switching that off and the build works
