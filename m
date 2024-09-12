From: "MROvaiz" <MROvaiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Thu, 12 Sep 2024 12:20:29 +0000
Message-ID: <341147.c2346135463@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2346135463
X-GitHub-Login: MROvaiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This usually happens when using flutter from `nix shell` instead of creating a dev shell and `nix develop`ing into it

As i mentioned, i have added flutter in environment pkg in my config file.
```nix
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    flutter
  ];
}
```
[git-flutter-config-file](https://github.com/MROvaiz/nixos-config/blob/af8e687bd00cbc04d62ab3d7c698b8688ee83928/modules/nixos/development/flutter.nix)

I want to develop for linux and web for now.
