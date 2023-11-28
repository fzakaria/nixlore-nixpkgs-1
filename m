From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Avoid some list allocations in check-meta when checking licenses
Date: Tue, 28 Nov 2023 02:09:02 +0000
Message-ID: <269782.c1828947245@nixpkgs.nixlore.dev>
In-Reply-To: <269782@nixpkgs.nixlore.dev>
References: <269782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269782#issuecomment-1828947245
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could singleton lists be special cased in the interpreter to improve performance?

They are already.
