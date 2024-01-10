From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] keycloak: 23.0.3 -> 23.0.4
Date: Wed, 10 Jan 2024 15:14:25 +0000
Message-ID: <279931.c1885038982@nixpkgs.nixlore.dev>
In-Reply-To: <279931@nixpkgs.nixlore.dev>
References: <279931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279931#issuecomment-1885038982
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `mvnHash` is inconsistent on 23.11 and unstable. Same as https://github.com/NixOS/nixpkgs/pull/274758?
