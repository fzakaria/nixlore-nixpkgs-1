From: "JustAlternate" <JustAlternate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/factorio: disable builting mods introduced with Factorio Space Age
Date: Sun, 11 May 2025 13:10:21 +0000
Message-ID: <392183.c2869845751@nixpkgs.nixlore.dev>
In-Reply-To: <392183@nixpkgs.nixlore.dev>
References: <392183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392183#issuecomment-2869845751
X-GitHub-Login: JustAlternate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still a problem

Would it be possible to create something like this ?: 

```Nix
service.factorio.mod-list = ''
      mods = [
        {
          name = "base";
          enabled = true;
        }
        {
          name = "elevated-rails";
          enabled = false;
        }
        {
          name = "quality";
          enabled = false;
        }
        {
          name = "space-age";
          enabled = false;
        }
      ];
''
```
