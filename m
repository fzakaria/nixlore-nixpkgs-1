From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: switch to `switch-to-configuration-ng` by default
Date: Thu, 05 Sep 2024 08:09:01 +0000
Message-ID: <339727.c2330881794@nixpkgs.nixlore.dev>
In-Reply-To: <339727@nixpkgs.nixlore.dev>
References: <339727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339727#issuecomment-2330881794
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it's required to have this config to be able to use `switch-to-configuration-ng`:
```
  system.switch.enable = false;
  system.switch.enableNg = true;
```

> but turning off `system.switch.enable` still results in no `switch-to-configuration` implementation being used

Won't this change break `nixos-rebuild` for current users of `switch-to-configuration-ng`?
