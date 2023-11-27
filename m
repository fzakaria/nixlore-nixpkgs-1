From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: filter more options when listening has quic
Date: Mon, 27 Nov 2023 06:24:49 +0000
Message-ID: <270270.c1827192573@nixpkgs.nixlore.dev>
In-Reply-To: <270270@nixpkgs.nixlore.dev>
References: <270270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270270#issuecomment-1827192573
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This block is only used for unsupported options:
 - ssl
 - http2
 - proxy_protocol
Information from source code:
http://hg.nginx.org/nginx/file/tip/src/http/ngx_http_core_module.c#l4308
