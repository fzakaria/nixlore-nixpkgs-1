From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builder cert failure: darwin.linux-builder
Date: Sun, 31 Dec 2023 00:45:28 +0000
Message-ID: <277131.c1872637658@nixpkgs.nixlore.dev>
In-Reply-To: <277131@nixpkgs.nixlore.dev>
References: <277131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277131#issuecomment-1872637658
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using `nix-darwin`, you can use the Linux Builder with `nix.linux-builder.enable = true;` and you shouldn't run into this issue as this has been fixed on the `nix-darwin` side https://github.com/LnL7/nix-darwin/pull/791
