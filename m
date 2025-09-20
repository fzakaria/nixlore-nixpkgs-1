From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Sat, 20 Sep 2025 08:53:09 +0000
Message-ID: <420722.c3314821789@nixpkgs.nixlore.dev>
In-Reply-To: <420722@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#issuecomment-3314821789
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, since #443685 has reached nixos-25.05, my mautrix-whatsapp bridge fails to start:

> Legacy bridge config detected, but hacky network config migrator is not set

If I manually configure the database outside of appservice and set `appservice.database = lib.mkForce null;`, mautrix-whatsapp starts (with another error I'm still investigating).
