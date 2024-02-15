From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where-is-my-sddm theme doesn't display background image
Date: Thu, 15 Feb 2024 15:17:37 +0000
Message-ID: <289060.c1946304267@nixpkgs.nixlore.dev>
In-Reply-To: <289060@nixpkgs.nixlore.dev>
References: <289060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289060#issuecomment-1946304267
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure that `config.users.users.elrohirgt.home` interpolates to the full path of your home directory? Could you show me output of `cat /run/current-system/sw/share/sddm/themes/where_is_my_sddm_theme/theme.conf.user`?

Thank you for answering so soon!
The output of `cat /run/current-system/sw/share/sddm/themes/where_is_my_sddm_theme/theme.conf.user`:
```console
[General]
background=/home/elrohirgt/.login-background.jpg
backgroundFill=
backgroundMode=fill
```
