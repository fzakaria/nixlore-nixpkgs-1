From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajitPackages.sofa: init at 2024-04-30
Date: Sun, 04 May 2025 19:10:55 +0000
Message-ID: <308073.c2849372250@nixpkgs.nixlore.dev>
In-Reply-To: <308073@nixpkgs.nixlore.dev>
References: <308073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308073#issuecomment-2849372250
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this builds now but 
```
 ./result/bin/sofa                      
WARN - '/home/teto/.config/sofa/config.yaml': configuration not found, using empty default config
```
does nothing ? I have rofi installed though. `rofi -i` seems to call rofi but fails because rofi asks me what mode to show. 
I feel the --help could be more detailed.  https://github.com/f4z3r/sofa shows neat config but out of the box the config does nothing (ie `using empty default config` ) ?
