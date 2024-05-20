From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: fix the systemd-network-wait-online@ template.
Date: Mon, 20 May 2024 09:35:23 +0000
Message-ID: <308323.c2120063441@nixpkgs.nixlore.dev>
In-Reply-To: <308323@nixpkgs.nixlore.dev>
References: <308323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308323#issuecomment-2120063441
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I guess it begs the question why do we put all networkd settings under `systemd.network.*` instead of `systemd.networkd.*`?

I agree, moving to the upstream unit with our typical NixOS overrides makes sense.
