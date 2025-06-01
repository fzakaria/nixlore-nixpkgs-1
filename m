From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gsl, with gcc.arch and gcc.tune set to icelake-client
Date: Sun, 01 Jun 2025 18:16:35 +0000
Message-ID: <362759.c2927647650@nixpkgs.nixlore.dev>
In-Reply-To: <362759@nixpkgs.nixlore.dev>
References: <362759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362759#issuecomment-2927647650
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on `tigerlake`.

Potentially related: https://savannah.gnu.org/bugs/?60335

Adding `-ffp-contract=off` prevents the failure, but I don't know if that's a good idea.
