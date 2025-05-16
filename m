From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty-graphics: init at 0.15.1
Date: Fri, 16 May 2025 18:41:26 +0000
Message-ID: <407258.c2887437537@nixpkgs.nixlore.dev>
In-Reply-To: <407258@nixpkgs.nixlore.dev>
References: <407258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407258#issuecomment-2887437537
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comment, @VuiMuich, it helped push me into the right direction.

Happy to report that this PR works as I'd expect, i.e.:

- [x] Spawn a new alacritty window
```
nix run github:nixos/nixpkgs/pull/407258/merge#alacritty-graphics -- --config-file /dev/null
```
- [x] Show an [image](https://www.mkg-hamburg.de/sites/default/files/styles/collection_object_desktop/public/externals/8/5/853cb77ec2c7ec98097d97d5f8071434.jpg.webp?itok=zkCDbQq7) using `timg` in the spawned alacritty window:
```
nix run nixpkgs#timg -- -ps 'https://www.mkg-hamburg.de/sites/default/files/styles/collection_object_desktop/public/externals/8/5/853cb77ec2c7ec98097d97d5f8071434.jpg.webp?itok=zkCDbQq7'
```

![image](https://github.com/user-attachments/assets/90cbbdb3-0d8c-4948-a5cc-b0c0b2297464)
