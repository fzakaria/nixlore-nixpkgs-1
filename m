From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: Generate host keys if not set
Date: Sat, 02 Mar 2024 10:27:28 +0000
Message-ID: <292036.c1974757440@nixpkgs.nixlore.dev>
In-Reply-To: <292036@nixpkgs.nixlore.dev>
References: <292036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292036#issuecomment-1974757440
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with this module. When will these keys be generated and how often?

probably it will generate a new key on bootup every time, because initrd storage is ephemeral. i noted this in the hostkeys description

![image](https://github.com/NixOS/nixpkgs/assets/757752/7656ed1e-64ea-4ab8-ab95-b5e0362ddfde)
