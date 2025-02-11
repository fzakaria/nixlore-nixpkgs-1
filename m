From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: init
Date: Tue, 11 Feb 2025 14:41:58 +0000
Message-ID: <376100.c2651023702@nixpkgs.nixlore.dev>
In-Reply-To: <376100@nixpkgs.nixlore.dev>
References: <376100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376100#issuecomment-2651023702
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply,
in regards to:
>    You need to add the netbox_4_2 test, so that this line refers to a test that exists: netbox = .#nixosTests.netbox_4_2;`

This test exists already, I think, it seems to be automatically defined, and you can run it with `nix run nixosTests.netbox_4_2`.

> We need to set netbox_4_2 as the new default version for new NixOS installations
> We need to change the netbox alias to point to the new latest version 4.2

Will be done asap, I tried to avoid this due to breaking changes between 4.1 and 4.2 (especially extension API). 

> We need to remove the old netbox_4_0 version
> We need to document the breaking change [...]

Will be done asap. I suspect this means this PR is not backportable to 24.11?
