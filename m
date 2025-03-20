From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 20 Mar 2025 19:10:19 +0000
Message-ID: <385040.c2741427140@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#issuecomment-2741427140
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `()` in the if block—both unnecessary & did not match the other branch stylistically.

@ofborg test movim
