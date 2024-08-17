From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus cannot create new instances
Date: Sat, 17 Aug 2024 15:51:42 +0000
Message-ID: <333293.c2294897008@nixpkgs.nixlore.dev>
In-Reply-To: <333293@nixpkgs.nixlore.dev>
References: <333293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333293#issuecomment-2294897008
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue. My issue was resolved by removing `virtualisation.lxd.enable = true`, since lxd adds it's own subuid space.
