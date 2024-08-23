From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.notdeft: fix build
Date: Fri, 23 Aug 2024 23:42:52 +0000
Message-ID: <336866.r2258250205@nixpkgs.nixlore.dev>
In-Reply-To: <336866@nixpkgs.nixlore.dev>
References: <336866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336866#pullrequestreview-2258250205
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, builds correctly on both x86_64 and AArch64.

I don't really understand why it was failing on Hydra, but I guess something broke in `staging` and altered some things, because it built fine on `master` even without this modification.

Reviewed-by: nessdoor <nessdoor@users.noreply.github.com>
