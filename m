From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypercore: init at 11.7.0
Date: Thu, 15 May 2025 15:33:40 +0000
Message-ID: <403381.c2884261529@nixpkgs.nixlore.dev>
In-Reply-To: <403381@nixpkgs.nixlore.dev>
References: <403381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403381#issuecomment-2884261529
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> $out only contains `/lib`, aren't js libraries not usually packaged in nixpkgs?

They can still be used AFAIK, and we need it for an NGI project ([more details](https://github.com/NixOS/nixpkgs/pull/404422#issuecomment-2862153786)).
