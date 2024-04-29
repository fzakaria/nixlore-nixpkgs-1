From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages.mkKdeDerivation: move Qt Designer plugins out of $dev
Date: Mon, 29 Apr 2024 05:53:13 +0000
Message-ID: <305807.c2081936881@nixpkgs.nixlore.dev>
In-Reply-To: <305807@nixpkgs.nixlore.dev>
References: <305807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305807#issuecomment-2081936881
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs kde-designer-outputs
❯ nix-store -qR ./result | grep devtools
```
