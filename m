From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb{,-6_0}: use new apple sdk pattern
Date: Fri, 03 Jan 2025 18:16:12 +0000
Message-ID: <370666.c2569634441@nixpkgs.nixlore.dev>
In-Reply-To: <370666@nixpkgs.nixlore.dev>
References: <370666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370666#issuecomment-2569634441
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mongodb` looks plain dead on darwin on master, overriding stdenv with `llvmPackages_16.stdenv` doesn't help either. I guess I'll merge as is...
