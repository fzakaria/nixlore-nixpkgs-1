From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm14: add patch to clear GOTOffsetMap
Date: Wed, 31 Jan 2024 16:50:06 +0000
Message-ID: <285309.c1919506519@nixpkgs.nixlore.dev>
In-Reply-To: <285309@nixpkgs.nixlore.dev>
References: <285309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285309#issuecomment-1919506519
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that to test this for umap you also need these two changes:

* https://github.com/NixOS/nixpkgs/pull/284690
* https://github.com/NixOS/nixpkgs/pull/284824
