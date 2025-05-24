From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Sat, 24 May 2025 22:35:06 +0000
Message-ID: <345265.c2907243273@nixpkgs.nixlore.dev>
In-Reply-To: <345265@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#issuecomment-2907243273
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `signal-desktop-source` is default in https://github.com/NixOS/nixpkgs/pull/399198, the aims of this PR can be achieved simply with

```nix
pkgs.signal-desktop.override {
  withAppleEmojis = true;
}
```
