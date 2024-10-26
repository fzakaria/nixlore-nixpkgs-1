From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: revert enabling TLS verification when `NIX_SSL_CERT_FILE`
Date: Sat, 26 Oct 2024 12:35:40 +0000
Message-ID: <351420.c2439568571@nixpkgs.nixlore.dev>
In-Reply-To: <351420@nixpkgs.nixlore.dev>
References: <351420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351420#issuecomment-2439568571
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For bootstrap, I suspect we may need to bundle `cacert` in the bootstrap tools, which might not be so bad.
