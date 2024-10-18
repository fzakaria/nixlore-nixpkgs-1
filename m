From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Fri, 18 Oct 2024 21:22:58 +0000
Message-ID: <348821.c2423251450@nixpkgs.nixlore.dev>
In-Reply-To: <348821@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#issuecomment-2423251450
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i wish this was part of the documentation:
```nix
nix-prefetch '{ stdenv, fetchzip }: stdenv.mkDerivation rec { name = "test"; src = fetchzip { url = https://msedgedriver.azureedge.net/130.0.2849.1/edgedriver_mac64_m1.zip; stripRoot = false; }; }'
```
