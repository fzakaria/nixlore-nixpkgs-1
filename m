From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: 1.11.61 -> 1.11.63
Date: Thu, 28 Mar 2024 22:40:56 +0000
Message-ID: <299820.r1967482930@nixpkgs.nixlore.dev>
In-Reply-To: <299820@nixpkgs.nixlore.dev>
References: <299820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299820#pullrequestreview-1967482930
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tried to build with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 299820"` first, but that built `element-web` instead (though successfully).

Instead, `nix build .#element-desktop && ./result/bin/element-desktop` worked as expected on aarch64-darwin. I tested the app and was able to sign in and send messages 👍 

@yu-re-ka `element-desktop.nix` uses `electron`, which is already version 29.1.4. So I'd say there's nothing to be done regarding that, right?

Reviewed-by: iFreilicht <iFreilicht@users.noreply.github.com>
