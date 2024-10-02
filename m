From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: remove `with lib;`
Date: Wed, 02 Oct 2024 07:24:05 +0000
Message-ID: <343476.c2387795840@nixpkgs.nixlore.dev>
In-Reply-To: <343476@nixpkgs.nixlore.dev>
References: <343476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343476#issuecomment-2387795840
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build anymore:

```nix
       error: undefined variable 'mkDefault'

       at /nix/store/r2hk87rfvc5fpfbl2bj64a3x7mcq9f6c-source/nixos/modules/services/networking/i2pd.nix:631:22:

          630|             config = {
          631|               name = mkDefault name;
             |                      ^
          632|             };
```
