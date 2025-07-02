From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sparrow aarch64
Date: Wed, 02 Jul 2025 20:24:30 +0000
Message-ID: <362516.c3029223115@nixpkgs.nixlore.dev>
In-Reply-To: <362516@nixpkgs.nixlore.dev>
References: <362516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362516#issuecomment-3029223115
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix run github:emmanuelrosa/btc-clients-nix/sparrow-aarch64#.sparrow

I think you need to add `aarch64-linux` in your `flake.nix`, I'm getting:

```
error: flake 'github:emmanuelrosa/btc-clients-nix/sparrow-aarch64' does not provide attribute 'sparrow'
```

Maybe you should just go ahead and create a (draft) Pull Request on Nixpkgs and I can test from there?
