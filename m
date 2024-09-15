From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm-qt: `cannot open display` under wayland
Date: Sun, 15 Sep 2024 16:30:39 +0000
Message-ID: <333964.c2351665852@nixpkgs.nixlore.dev>
In-Reply-To: <333964@nixpkgs.nixlore.dev>
References: <333964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333964#issuecomment-2351665852
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: it was caused by setting
```
  qt = {
    enable = true;
    style = "gtk2";
    platformTheme = "gtk2";
  };
```
Is that to be expected?

`telegram-desktop` and `keepassxc` also fail with the same message, other qt programs work.
