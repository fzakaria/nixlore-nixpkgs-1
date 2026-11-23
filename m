From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Mon, 23 Nov 2026 18:42:16 +0000
Message-ID: <371092.c7110536014@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-7110536014
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this comment https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4117863237 still applies and needs a fix, since the rewrite now reaches `gcc/config/linux.h`, but applying the postPatch substitution to the patched GCC 16.2 header gives `<mlibc-out>/usr/lib/ld.so`. The loader is installed at `<mlibc-out>/lib/ld.so`
