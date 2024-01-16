From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendDerivation: Add derivation attribute
Date: Tue, 16 Jan 2024 19:51:29 +0000
Message-ID: <281161.c1894410816@nixpkgs.nixlore.dev>
In-Reply-To: <281161@nixpkgs.nixlore.dev>
References: <281161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281161#issuecomment-1894410816
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling it `derivationPath` and making it just a string because of the uncertainties re https://github.com/NixOS/nix/issues/9774#issuecomment-1894409130 is also compelling to me.
