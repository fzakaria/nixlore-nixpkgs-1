From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Fri, 29 Dec 2023 23:28:50 +0000
Message-ID: <269548.c1872389096@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1872389096
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then `-DLIBCXX_ABI_VERSION=2` or `-DLIBCXX_ABI_NAMESPACE=__nix`.
