From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 17:05:59 +0000
Message-ID: <303846.c2057412958@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2057412958
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the service with

```nix
  services.handheld-daemon = {
    enable = true;
    user = username;
    package = (pkgs.callPackage ../../apps/handheld-daemon/package.nix { }).override {
    };
  };
```

And the daemon runs...
But what should happen now, or how could I test it (on my ROG Ally)? 😊
