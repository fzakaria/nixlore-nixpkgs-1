From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DRAFT: mesa: 24.0.5 -> 24.1.0-rc1
Date: Thu, 25 Apr 2024 11:57:38 +0000
Message-ID: <306738.c2077010879@nixpkgs.nixlore.dev>
In-Reply-To: <306738@nixpkgs.nixlore.dev>
References: <306738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306738#issuecomment-2077010879
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Package ‘intel-gmmlib-22.3.18’ in /nix/store/ii367gih22rvfvxai006ijxjifabwcks-source/pkgs/development/libraries/intel-gmmlib/default.nix:30 is not available on the requested hostPlatform:
  hostPlatform.config = "aarch64-unknown-linux-gnu"
  package.meta.platforms = [
    "x86_64-linux"
    "i686-linux"
  ]
  package.meta.badPlatforms = [ ]
, refusing to evaluate.
```

@K900 got a specific `hardware.opengl` config that I should test?
