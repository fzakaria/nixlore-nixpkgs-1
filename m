From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add astronvim plugins
Date: Thu, 26 Dec 2024 15:09:14 +0000
Message-ID: <368283.c2562874330@nixpkgs.nixlore.dev>
In-Reply-To: <368283@nixpkgs.nixlore.dev>
References: <368283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368283#issuecomment-2562874330
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much better way would be to store your nvim configuration alongside NixOS config

```nix
home.file.".config/nvim".source = ./my-nvim-config;
```
