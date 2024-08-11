From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Sun, 11 Aug 2024 09:45:33 +0000
Message-ID: <332719.c2282698782@nixpkgs.nixlore.dev>
In-Reply-To: <332719@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#issuecomment-2282698782
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will see if I can find the time this week to look into adding support for this to sops-nix.

I think there already is logic to make this work in sops-nix with system-sysusers (probably gated behind `systemd.sysusers.enable`). Userborn right now is aliased to `systemd-sysusers.service` so if we just also enable whatever is done to make it work with sysusers, it should also just work with userborn.

cc @Mic92
