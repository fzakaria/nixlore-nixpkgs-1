From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: waydroid
Date: Sat, 21 Jun 2025 05:06:20 +0000
Message-ID: <418453.c2993333320@nixpkgs.nixlore.dev>
In-Reply-To: <418453@nixpkgs.nixlore.dev>
References: <418453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418453#issuecomment-2993333320
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can simply override the python version to 3.12

```nix
pkgs.waydroid.override {
  python3Packages = pkgs.python312Packages;
}
```
