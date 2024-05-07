From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdevil: fix compilation on Darwin with clang
Date: Tue, 07 May 2024 12:54:33 +0000
Message-ID: <309606.c2098341079@nixpkgs.nixlore.dev>
In-Reply-To: <309606@nixpkgs.nixlore.dev>
References: <309606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309606#issuecomment-2098341079
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mind sharing the code you tried? (I ask since I don't have a darwin machine, but might be able to help debug nonetheless.)

I tried `-Wno-incompatible-function-pointer-types` alongside the `-Wno-register` that was already added in this PR.
