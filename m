From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: filter more options when listening has quic
Date: Sun, 24 Dec 2023 21:03:49 +0000
Message-ID: <270270.c1868593180@nixpkgs.nixlore.dev>
In-Reply-To: <270270@nixpkgs.nixlore.dev>
References: <270270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270270#issuecomment-1868593180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a test case? Maybe i configured wrong.

Not easily :/

but I I am getting the following:
```
                listen 0.0.0.0:443 quic default_server reuseport ;
                listen 0.0.0.0:443 ssl default_server reuseport backlog=1024 deferred fastopen=256;
                listen [::]:443 quic default_server reuseport ;
                listen [::]:443 ssl default_server reuseport backlog=1024 deferred fastopen=256;
                server_name _ ;
                http2 on;
                http3 on;
                http3_hq off;
```
