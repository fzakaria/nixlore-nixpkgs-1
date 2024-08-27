From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: add mac bin
Date: Tue, 27 Aug 2024 10:32:28 +0000
Message-ID: <337659.r2262872933@nixpkgs.nixlore.dev>
In-Reply-To: <337659@nixpkgs.nixlore.dev>
References: <337659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337659#pullrequestreview-2262872933
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As CI mentions:
```
Some new/changed Nix files are not properly formatted
Please go to the Nixpkgs root directory, run `nix-shell`, then:
nixfmt 'pkgs/applications/video/obs-studio/darwin.nix' 'pkgs/applications/video/obs-studio/linux.nix'
```

I'm also not a fan of the fact that this structure will cause breakage _and_ make overriding for linux much harder :/
