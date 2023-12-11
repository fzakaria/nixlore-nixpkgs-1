From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2dec: Fix cross-compilation
Date: Mon, 11 Dec 2023 23:10:02 +0000
Message-ID: <273610.c1851040871@nixpkgs.nixlore.dev>
In-Reply-To: <273610@nixpkgs.nixlore.dev>
References: <273610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273610#issuecomment-1851040871
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi from one side -- I like this suggestion,  but isn't it break stuff from here https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1221 ?
