From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio: 0.6.19 -> 0.7.1, refactor, adopt
Date: Thu, 15 Feb 2024 09:25:28 +0000
Message-ID: <285231.c1945682719@nixpkgs.nixlore.dev>
In-Reply-To: <285231@nixpkgs.nixlore.dev>
References: <285231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285231#issuecomment-1945682719
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam @tobim This breaks all packages depending restinio. :)  Both of opendht and jami depend on http-parser but restinio switched to llhttp in 0.7.
