From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: filter more options when listening has quic
Date: Sun, 24 Dec 2023 18:46:55 +0000
Message-ID: <270270.c1868575252@nixpkgs.nixlore.dev>
In-Reply-To: <270270@nixpkgs.nixlore.dev>
References: <270270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270270#issuecomment-1868575252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use the services.nginx.virtualHosts.<name>.quic option, otherwise it won't work.
