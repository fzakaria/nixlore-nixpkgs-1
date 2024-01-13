From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: change etags for statically compressed files served from store
Date: Sat, 13 Jan 2024 20:31:22 +0000
Message-ID: <278380.c1890761560@nixpkgs.nixlore.dev>
In-Reply-To: <278380@nixpkgs.nixlore.dev>
References: <278380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278380#issuecomment-1890761560
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://trac.nginx.org/nginx/ticket/2351 - this variant is being considered by developers,

That sounds like a more robust and generic solution. The Nixpkgs solution is more narrow in scope, so I don't really think it would work for upstream as is.
