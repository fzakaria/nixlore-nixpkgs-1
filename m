From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-instafix: init at 0.2.1
Date: Mon, 26 Feb 2024 21:45:11 +0000
Message-ID: <275402.c1965350405@nixpkgs.nixlore.dev>
In-Reply-To: <275402@nixpkgs.nixlore.dev>
References: <275402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275402#issuecomment-1965350405
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275402` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- git-instafix

Ofborg darwin seem to be failing due to a linker error, consider marking it `meta.broken = stdenv.isDarwin`
