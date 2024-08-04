From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deconz: 2.26.3 -> 2.27.6
Date: Sun, 04 Aug 2024 07:56:01 +0000
Message-ID: <331165.c2267409531@nixpkgs.nixlore.dev>
In-Reply-To: <331165@nixpkgs.nixlore.dev>
References: <331165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331165#issuecomment-2267409531
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently upstream has a login redirect bug which means that accessing http://myserver/ wrongly redirects to http://myserver/pwa/login.html (non-functional) instead of the correct http://myserver/pwa/login2.html (note the '2').

https://forum.phoscon.de/t/web-access-not-working/5023/4

The workaround is to not rely on the redirect.

(I didn't notice this issue at first, because I was already logged in during the upgrade.)
