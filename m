From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sm64ex: Executable not added into PATH.
Date: Sat, 05 Jul 2025 16:33:42 +0000
Message-ID: <422727.c3039314708@nixpkgs.nixlore.dev>
In-Reply-To: <422727@nixpkgs.nixlore.dev>
References: <422727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422727#issuecomment-3039314708
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this using `programs.sm64ex.packages = pkgs.sm64coopdx;` as well and had the same issue.
I changed the build flags and disabled settings temporarily but no dice.
