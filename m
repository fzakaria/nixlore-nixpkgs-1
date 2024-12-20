From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_19.libclc: fix cross compilation
Date: Fri, 20 Dec 2024 02:51:43 +0000
Message-ID: <366701.c2556161093@nixpkgs.nixlore.dev>
In-Reply-To: <366701@nixpkgs.nixlore.dev>
References: <366701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366701#issuecomment-2556161093
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.aarch64-multiplatform.llvmPackages_19.libclc pkgsCross.aarch64-multiplatform.llvmPackages_18.libclc
