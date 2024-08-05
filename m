From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: pkgs{compressDrv,compressDrvWeb} improve clarity
Date: Mon, 05 Aug 2024 14:10:37 +0000
Message-ID: <332466.c2269176255@nixpkgs.nixlore.dev>
In-Reply-To: <332466@nixpkgs.nixlore.dev>
References: <332466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332466#issuecomment-2269176255
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is perfect!

> nix build GitHub:nix-community/noogle#ui --override-input nixpkgs-master {your url}

Any flags I am missing?

```
[motiejus@vno1-gdrx:~/code/nixpkgs]$ nix build GitHub:nix-community/noogle#ui --override-input nixpkgs-master https://github.com/NixOS/nixpkgs
error: 'GitHub:nix-community/noogle#ui' is not a valid URL

[motiejus@vno1-gdrx:~/code/nixpkgs]$ 
```
