From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: 1.12.1 -> 1.14.0
Date: Mon, 19 Feb 2024 06:39:13 +0000
Message-ID: <282245.c1951796902@nixpkgs.nixlore.dev>
In-Reply-To: <282245@nixpkgs.nixlore.dev>
References: <282245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282245#issuecomment-1951796902
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, who will be dealing with packages that use older C++? 
 - [x] [`rapidjson`](https://hydra.nixos.org/build/250243905)
   /cc maintainer @dotlambda
 - [x] [`libqtdbustest`](https://hydra.nixos.org/build/250214266)
   https://github.com/NixOS/nixpkgs/pull/290647
 - [x] [`boolector`](https://hydra.nixos.org/build/250303946)
   https://github.com/NixOS/nixpkgs/pull/290693
 - [x] [`lib3mf`](https://hydra.nixos.org/build/250249431)
