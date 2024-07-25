From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 25 Jul 2024 22:50:07 +0000
Message-ID: <314440.c2251527880@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2251527880
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m I wish i could just:

```
  services.radicle = {
    enable = true;
    # ..
    pinned = [ "rad:z2eeB9LF8fDNJQaEcvAWxQmU7h2PG" ];
  };
```

as it seems rather common need, and having to figure out and mimick config-file structure
seems like an unnecessary chore. :D
