From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swig1, swig2: remove
Date: Mon, 26 Aug 2024 08:28:20 +0000
Message-ID: <336845.r2260107135@nixpkgs.nixlore.dev>
In-Reply-To: <336845@nixpkgs.nixlore.dev>
References: <336845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336845#pullrequestreview-2260107135
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I was confused by build failure of `soapysdr`, but it turns out that only Python 3.12 build fails. It fails even without this PR due to removal of distutils. `soapysdr` for Python 3.11 builds fine.

Reviewed-by: wentasah <wentasah@users.noreply.github.com>
