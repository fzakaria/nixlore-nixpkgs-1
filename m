From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k9s: use finalAttrs, renew, ship skins
Date: Sat, 12 Jul 2025 16:48:35 +0000
Message-ID: <424624.c3065861133@nixpkgs.nixlore.dev>
In-Reply-To: <424624@nixpkgs.nixlore.dev>
References: <424624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424624#issuecomment-3065861133
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen do the skins work for you as-is with this change? I added
```
ui:
  skin: red
```

to my `config.yaml`, but it didn't seem to do anything. when I copied the skins to `~/.config/k9s/skins` that line did work.
