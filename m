From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Sun, 16 Mar 2025 07:35:20 +0000
Message-ID: <389036.c2727243377@nixpkgs.nixlore.dev>
In-Reply-To: <389036@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#issuecomment-2727243377
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am just wondering how many packages on darwin benefit from this pr, e.g (on aarch64-darwin) scalapack was built with failure, but with this pr, it can be built with success. So is the mumps_par package depend on scalapack, that is why i add the third commit 
"mumps_par: unmark broken on darwin platform"
