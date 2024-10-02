From: "plul" <plul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openresolv: `resolvconf -R` fails
Date: Wed, 02 Oct 2024 19:21:41 +0000
Message-ID: <345873.c2389508876@nixpkgs.nixlore.dev>
In-Reply-To: <345873@nixpkgs.nixlore.dev>
References: <345873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345873#issuecomment-2389508876
X-GitHub-Login: plul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been reported before. Conclusion is not worth it to add sed dependency. See

https://github.com/NixOS/nixpkgs/pull/243691
