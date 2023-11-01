From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste-classic: init at unstable-2020-12-08
Date: Wed, 01 Nov 2023 13:16:33 +0000
Message-ID: <264717.c1788938302@nixpkgs.nixlore.dev>
In-Reply-To: <264717@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717#issuecomment-1788938302
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you want to expose `celeste-classic-pm` in `pkgs` (also, I'm not sure about the descriptiveness of the name)? If so, add it to all-packages:

```nix
celeste-classic-pm = pkgs.celeste-classic.override {
  practiceMod = true;
};
```
