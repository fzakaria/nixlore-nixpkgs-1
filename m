From: "ljuzig" <ljuzig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Tue, 11 Mar 2025 22:49:37 +0000
Message-ID: <387294.c2715874118@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2715874118
X-GitHub-Login: ljuzig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`electron 33` built without any errors using `lib.toInt`:
```
[nix-shell]$ electron -v
v33.4.2
```
