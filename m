From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 20:24:57 +0000
Message-ID: <284507.rc1486733173@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1485696190@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1485696190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486733173
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix

> I am removing mkRenamedOptionModule from Docker to avoid warnings. I would like to avoid introducing extra attributes in the migration process. I would go like this:

I still wonder why to stretch the meaning of `enableNvidia` at all, rather than just eventually delete it as per https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486262906
