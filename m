From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] llvmPackages_{[12, 17] + git}.libcxx: re-export libcxxabi new, delete, exceptions
Date: Mon, 22 Jan 2024 03:54:31 +0000
Message-ID: <282624.c1903151072@nixpkgs.nixlore.dev>
In-Reply-To: <282624@nixpkgs.nixlore.dev>
References: <282624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282624#issuecomment-1903151072
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on Matrix, I applied this PR to staging and reverted all workarounds for #166205. After fixing a few unrelated issues (see #282764 and #282777), I was able to build the following flake successfully on Darwin (see below gist).

* Testing branch: https://github.com/reckenrode/nixpkgs/tree/cc-wrapper-libcxx
* Gist: https://gist.github.com/reckenrode/b2fd338cc3b07096d13ea57360eeaf8d
