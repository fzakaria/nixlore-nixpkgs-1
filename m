From: "M0NsTeRRR" <M0NsTeRRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-azuretools.vscode-containers: init at 2.0.3
Date: Sun, 06 Jul 2025 17:39:14 +0000
Message-ID: <422902.c3042288794@nixpkgs.nixlore.dev>
In-Reply-To: <422902@nixpkgs.nixlore.dev>
References: <422902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422902#issuecomment-3042288794
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first package, so maybe I did something wrong, but here is what I did before your review:
```
❯ nix-prefetch-url --unpack https://github.com/microsoft/vscode-containers/archive/refs/tags/v2.0.3.tar.gz
path is '/nix/store/bgpnb05xlkkkw0pm84c9w71glffgy2h1-v2.0.3.tar.gz'
1airwx8s8y1c6cx49vyy1ch230yi6xxndd2gh5idrqvhkd7f9agh

~
❯ nix-hash --to-sri --type sha256 1airwx8s8y1c6cx49vyy1ch230yi6xxndd2gh5idrqvhkd7f9agh
sha256-8KnkTptw49xigU+0Zns30YMhIAve70Q6Myx4pFHnOao=
```

And I've used this hash; is this not sufficient ?
