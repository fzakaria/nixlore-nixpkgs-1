From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Wed, 10 Sep 2025 10:46:32 +0000
Message-ID: <336454.c3274378752@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-3274378752
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking over prior discussion - I don't think there's anything to resolve here other than "don't nit about it", especially given that it's a meta attribute that doesn't really matter for overrides.

nixpkgs provides no guarantees that an override will work; the use of `finalAttrs` in nixpkgs expressions is just intended to make things marginally easier. If it doesn't happen to apply sensibly in some types of overrides, then the author _of the override_ is responsible to override correctly.
