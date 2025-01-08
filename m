From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: passthru clang when stdenv.cc.isClang
Date: Wed, 08 Jan 2025 22:24:01 +0000
Message-ID: <370969.c2578786912@nixpkgs.nixlore.dev>
In-Reply-To: <370969@nixpkgs.nixlore.dev>
References: <370969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370969#issuecomment-2578786912
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hraban well, needing `cc` at runtime is not a common enough ask for `stdenv` to make it completely easy.
