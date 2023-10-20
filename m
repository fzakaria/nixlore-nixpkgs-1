From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Fri, 20 Oct 2023 23:03:45 +0000
Message-ID: <262401.c1773491332@nixpkgs.nixlore.dev>
In-Reply-To: <262401@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#issuecomment-1773491332
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw #202922, but that is IMO not the way to go.
OpenSSL 3.X is **not recommended** for HAProxy.
As a direct quote from [SSL Library Support Wiki Page](https://github.com/haproxy/wiki/wiki/SSL-Libraries-Support-Status#openssl):

> At this point, **OpenSSL 3.x is basically only usable for personal sites**. Users seeking anything serious performance-wise will need to **stay on version 1.1.1 provided by their vendor** or to recompile one of the alternate libraries below.
