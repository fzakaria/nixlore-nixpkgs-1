From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: update broken itch.ovh urls to itch.zone
Date: Thu, 19 Jun 2025 23:33:56 +0000
Message-ID: <418182.c2989388521@nixpkgs.nixlore.dev>
In-Reply-To: <418182@nixpkgs.nixlore.dev>
References: <418182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418182#issuecomment-2989388521
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with 
```
nix-build . -A itch.src --check
nix-build /nix/store/1qqz048v97xr2qy6agj7wwg9njabiiqk-source.drv --check
```
