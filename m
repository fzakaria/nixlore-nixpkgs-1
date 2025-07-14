From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Mon, 14 Jul 2025 15:12:55 +0000
Message-ID: <424594.c3069970439@nixpkgs.nixlore.dev>
In-Reply-To: <424594@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#issuecomment-3069970439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay so apparently this is a common issue with freeformType submodules, that you can't reuse a value from the module inside the module itself? Sad, but seems to be a widespread limitation.

I tried doing something like that and it didn't help much:

```
settings = { config, ... }: {
  A = config.B;
  B = "";
};
