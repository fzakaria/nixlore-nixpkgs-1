From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lldap: bootstrap `jwt_secret` if not provided, lldap: remove emilylange from maintainers
Date: Sat, 09 Mar 2024 17:53:13 +0000
Message-ID: <294540.c1986930349@nixpkgs.nixlore.dev>
In-Reply-To: <294540@nixpkgs.nixlore.dev>
References: <294540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294540#issuecomment-1986930349
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is really bad, because it is trivially easy to generate an admin access token/cookie as attacker, if a jwt_secret is known.

Is there an upstream issue about it?
