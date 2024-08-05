From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Mon, 05 Aug 2024 20:21:17 +0000
Message-ID: <308097.c2269849733@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2269849733
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probly need to add autoAddDriverRunpath or addDriverRunpath

`autoAddDriverRunpath` did not seem to work (bins/libs got patched, but the same error occurs). I'm afraid this might be something deeper: there is no error saying CUDA could not be initialized etc., ALVR supposedly encounters an error return from a CUDA subroutine later on when encoding is actually attempted. :confused:
