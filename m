From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-desktop: 1.0.6 -> 1.5.1 / fix update-script
Date: Wed, 04 Dec 2024 08:51:12 +0000
Message-ID: <356737.r2477720680@nixpkgs.nixlore.dev>
In-Reply-To: <356737@nixpkgs.nixlore.dev>
References: <356737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356737#pullrequestreview-2477720680
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

works for me on linux

```
--------- Report for 'x86_64-linux' ---------
1 package built:
protonmail-desktop
```

```
 ./results/protonmail-desktop-x86_64-linux/bin/proton-mail
09:48:18.319 (main)     › App start is mac: false is windows: false islinux: true version: 1.5.1 params [
  '/nix/store/0755ah00p2nn7dpv62hkr3dcq7zgj3g1-electron-unwrapped-33.0.2/libexec/electron/electron',
  '/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar'
]
09:48:18.325 (main)     › Build info: {"idaTag":"ida-239","buildTag":"ida-239","appVersion":"1.5.1"}
```

Reviewed-by: rsniezek <rsniezek@users.noreply.github.com>
