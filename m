From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: apisix
Date: Fri, 29 Dec 2023 13:23:24 +0000
Message-ID: <277539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277539
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

API Gateway written in Lua on top of openresty/nginx.

**Metadata**

* homepage URL: https://apisix.apache.org/
* source URL: https://github.com/apache/apisix/
* license: asl20
* platforms: seems to mostly target linux; debian/EL packages and container image available

---

I've tried my novice Nix skills on this, but Lua packaging seems to be very reliant on dependencies having generated packages, and this one has some very specialized ones. I also couldn't get it to build from source, since it seems to want a single PCRE path with lib and include that is split up into several derivations in nixpkgs. The Makefile also has a check that doesn't work with "luarocks-wrapped".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277539
