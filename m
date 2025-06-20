From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.tpm2-pytss
Date: Fri, 20 Jun 2025 19:30:22 +0000
Message-ID: <418445.c2992607025@nixpkgs.nixlore.dev>
In-Reply-To: <418445@nixpkgs.nixlore.dev>
References: <418445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418445#issuecomment-2992607025
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can probably be fixed by applying https://github.com/tpm2-software/tpm2-pytss/commit/6ab4c74e6fb3da7cd38e97c1f8e92532312f8439 using `fetchpatch`
