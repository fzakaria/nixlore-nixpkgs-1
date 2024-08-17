From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Sat, 17 Aug 2024 05:57:20 +0000
Message-ID: <314716.c2294656582@nixpkgs.nixlore.dev>
In-Reply-To: <314716@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#issuecomment-2294656582
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't updateAutotoolsGnuConfigScriptsHook a subset of autoreconfHook, so you only need the latter?
