From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/auto-upgrade: add optional `onFailure` service
Date: Fri, 24 May 2024 18:17:26 +0000
Message-ID: <314002.c2130119819@nixpkgs.nixlore.dev>
In-Reply-To: <314002@nixpkgs.nixlore.dev>
References: <314002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314002#issuecomment-2130119819
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, you can already do this with
>
> ```nix
> systemd.services.nixos-upgrade.onFailure = <...>;
> ```
Thanks, i wasn't aware of that. I still think that adding this option would be a good idea because it would be discoverable and more approachable by less knowledgeable users like me.
