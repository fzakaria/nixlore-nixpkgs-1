From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 23.0.1 -> 23.0.3
Date: Sat, 20 Jan 2024 21:36:49 +0000
Message-ID: <274478.c1902270662@nixpkgs.nixlore.dev>
In-Reply-To: <274478@nixpkgs.nixlore.dev>
References: <274478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274478#issuecomment-1902270662
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding https://www.keycloak.org/server/reverseproxy, `settings.proxy` ought to be `edge` for your usecase (https between user and nginx, then plain http between nginx and keyclock).
