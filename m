From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: support NIX_SSL_CERT_FILE as an impureEnvVar
Date: Thu, 30 Nov 2023 13:07:39 +0000
Message-ID: <271161.c1833755202@nixpkgs.nixlore.dev>
In-Reply-To: <271161@nixpkgs.nixlore.dev>
References: <271161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271161#issuecomment-1833755202
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we should use the cert in fetchurl instead of using --insecure. See my PR https://github.com/NixOS/nixpkgs/pull/259179.
