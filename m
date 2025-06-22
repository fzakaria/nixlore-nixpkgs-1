From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice (cross-compilation)
Date: Sun, 22 Jun 2025 21:25:04 +0000
Message-ID: <419090.c2994459644@nixpkgs.nixlore.dev>
In-Reply-To: <419090@nixpkgs.nixlore.dev>
References: <419090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419090#issuecomment-2994459644
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw the same error happens on `channel:nixos-24.11` (and `channel:nixos-25.05`). 

```
builder for '/nix/store/ffxhwspcz8qxi67dxcy3c3qh7fvdpw78-lp_solve-aarch64-unknown-linux-gnu-5.5.2.11.drv' failed with exit code 127;
...
ccc: line 12: cc: command not found
```
