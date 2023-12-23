From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: filter more options when listening has quic
Date: Sat, 23 Dec 2023 07:55:57 +0000
Message-ID: <270270.c1868234659@nixpkgs.nixlore.dev>
In-Reply-To: <270270@nixpkgs.nixlore.dev>
References: <270270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270270#issuecomment-1868234659
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, it doesn’t seem to work, with this variant the error does not occur:
```
      listen = [
        { addr = "0.0.0.0"; port = 443; extraParameters = [ "deferred" "quic" "ssl" ]; }
      ];
```
