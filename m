From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxStable: 1.24.0 -> 1.26.0
Date: Tue, 07 May 2024 09:24:14 +0000
Message-ID: <307066.c2097847100@nixpkgs.nixlore.dev>
In-Reply-To: <307066@nixpkgs.nixlore.dev>
References: <307066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307066#issuecomment-2097847100
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 307066` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- devpi-client
- devpi-client.dist

  6 packages built:

- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxShibboleth
- nginxShibboleth.doc
