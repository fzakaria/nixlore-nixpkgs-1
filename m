From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] keycloak: 25.0.6 -> 26.0.0
Date: Fri, 04 Oct 2024 23:42:35 +0000
Message-ID: <346439.c2394793202@nixpkgs.nixlore.dev>
In-Reply-To: <346439@nixpkgs.nixlore.dev>
References: <346439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346439#issuecomment-2394793202
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is broken with the NixOS module as the config file in the build process isn't respected

It seems that our `kc.sh build` process isn't working at all, do you have any idea?

Edit: It ends up having something to do with `kc.home.dir`
