From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jfsutils: not reproducible
Date: Thu, 21 Mar 2024 12:45:18 +0000
Message-ID: <276433.c2012193464@nixpkgs.nixlore.dev>
In-Reply-To: <276433@nixpkgs.nixlore.dev>
References: <276433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276433#issuecomment-2012193464
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced with gcc+binutils built with `-ftrivial-auto-var-init=zero`, and also with `graphene-hardened-malloc` & `libfaketime`

![image](https://github.com/NixOS/nixpkgs/assets/54859825/2713db14-2005-433b-a96f-97d45936095e)

I think this is also reproduces with `llvmPackages_{15,16,17}.stdenv`
