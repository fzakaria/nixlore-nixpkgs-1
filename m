From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.withPackages: use mkDerivation (finalAttrs: { ... }) instead of buildEnv
Date: Sat, 25 May 2024 13:30:49 +0000
Message-ID: <312945.c2131269194@nixpkgs.nixlore.dev>
In-Reply-To: <312945@nixpkgs.nixlore.dev>
References: <312945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312945#issuecomment-2131269194
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last update (which prevents the overrides from affecting the formats) seems to fix the performance regression:
![image](https://github.com/NixOS/nixpkgs/assets/1962985/3f00c16c-f615-470c-85ba-254af28fd6f1)
The previous run reported some extra 60s – it might have been a CI fluke, but it got me worried.
