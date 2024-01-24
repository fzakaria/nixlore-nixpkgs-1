From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nginx.virtualHosts with forceSSL=true are open to a (minor) host-injection attack
Date: Wed, 24 Jan 2024 13:23:39 +0000
Message-ID: <277271.c1908115573@nixpkgs.nixlore.dev>
In-Reply-To: <277271@nixpkgs.nixlore.dev>
References: <277271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277271#issuecomment-1908115573
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, since this only redirects from http:// to https:// to itself, i.e. the Host: header value it received, I'm not sure if it can be exploited in any meaningful way, unless im missing something ofc. 

Presumably the format of $host is validated by nginx to prevent injection of header values and stuff like that.
