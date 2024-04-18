From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Thu, 18 Apr 2024 22:28:19 +0000
Message-ID: <297434.c2065429458@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2065429458
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This works very well now, thanks! Now I have to find out how to fix the hyprland login... :)

@arjan-s I use Hyprland and it works fine for me. I'm not sure what I could be doing differently that's making it work.

I use the version of Hyprland in nixpkgs, and I am using this PR via [`flake-utils-plus`](https://github.com/gytis-ivaskevicius/flake-utils-plus/tree/master)'s nixpkgs patching feature with a patch obtained by adding `.patch` to the end of this PR's url. Here's my config if it helps: https://github.com/Anomalocaridid/dotfiles.
