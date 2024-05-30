From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] mastodon: 4.2.8 -> 4.2.9
Date: Thu, 30 May 2024 20:47:34 +0000
Message-ID: <315952.c2140840261@nixpkgs.nixlore.dev>
In-Reply-To: <315952@nixpkgs.nixlore.dev>
References: <315952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315952#issuecomment-2140840261
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen I think this broke my setup. After deploying this I get an error 500 with the following error:
```
May 30 20:38:17 mastodon puma[725]: [cb8b41ce-2a37-4528-ab68-877baac50c9c] ActionDispatch::RemoteIp::IpSpoofAttackError (IP spoofing attack?! client 127.0.0.1 is not a trusted proxy HTTP_CLIENT_IP=nil HTTP_X_FORWARDED_FOR="<IPv6 of my laptop>, <IPv6 of the reverse proxy>"):
```
Please note that my mastodon runs in an nspawn container and the reverse-proxy on the host.

After `switch-to-configuration test`ing my previous generation with mastodon 4.2.8 it worked fine again.

EDIT: should've read the release notes first, apologies!
