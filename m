From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: prismlauncher on aarch64-darwin
Date: Sun, 20 Apr 2025 08:17:46 +0000
Message-ID: <400119.c2817057569@nixpkgs.nixlore.dev>
In-Reply-To: <400119@nixpkgs.nixlore.dev>
References: <400119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400119#issuecomment-2817057569
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build -vL github:NixOS/nixpkgs/b403bd0b59f14a166a43e7ffda334dac7ac17305#prismlauncher` builds fine on my end. Do you have some overlays that might be causing this?


Edit: I didn't see that you are building this on darwin
