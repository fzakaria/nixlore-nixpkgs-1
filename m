From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: fix build on darwin
Date: Sun, 19 Nov 2023 14:56:47 +0000
Message-ID: <268231.c1817878860@nixpkgs.nixlore.dev>
In-Reply-To: <268231@nixpkgs.nixlore.dev>
References: <268231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268231#issuecomment-1817878860
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268231` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist

  10 packages built:

- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxQuic
- nginxQuic.doc
- nginxShibboleth
- nginxShibboleth.doc
- openresty
- openresty.doc
