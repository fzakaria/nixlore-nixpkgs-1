From: "500InternalError" <500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Asusctl 5.0.10
Date: Sat, 06 Apr 2024 11:49:57 +0000
Message-ID: <300594.c2041060812@nixpkgs.nixlore.dev>
In-Reply-To: <300594@nixpkgs.nixlore.dev>
References: <300594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300594#issuecomment-2041060812
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's because the commit of supergfxctl in Cargo.lock changed?
If I don't change the hash, the package won't build.
