From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "firefox: default to speech synthesis enabled"
Date: Sat, 14 Oct 2023 23:14:54 +0000
Message-ID: <261058.c1763204433@nixpkgs.nixlore.dev>
In-Reply-To: <261058@nixpkgs.nixlore.dev>
References: <261058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261058#issuecomment-1763204433
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a simple 
```nix
pkgs.firefox.override { cfg.speechSynthesisSupport = true; } 
```
would re-enable speech synthesis, maybe documenting this explicitly somewhere would suffice?
