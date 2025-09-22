From: "Kabbone" <Kabbone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Mon, 22 Sep 2025 10:07:26 +0000
Message-ID: <420722.c3317980756@nixpkgs.nixlore.dev>
In-Reply-To: <420722@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#issuecomment-3317980756
X-GitHub-Login: Kabbone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, since #443685 has reached nixos-25.05, my mautrix-whatsapp bridge fails to start:
> 
> > Legacy bridge config detected, but hacky network config migrator is not set
> 
> If I manually configure the database outside of appservice and set `appservice.database = lib.mkForce null;`, mautrix-whatsapp starts (with another error I'm still investigating).

the change on the option is not in 25.05, it's only in unstable
