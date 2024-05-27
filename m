From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Mon, 27 May 2024 22:05:26 +0000
Message-ID: <297434.c2134090790@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2134090790
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update:
> 
>     1. ly is rewritten in zig in newest commits. This pr migrates to it which fix many issues in the old implementation.
> 
>     2. remove some wrappers in ly module because they are not necessary in the new implementation
> 
>     3. tested by the nixos test (only x11)
> 
>     4. rebase on master
> 
> 
> The above issues on pam and wayland can be tested again with the new implementation. They may be fixed now?

Just tested it. Unfortunately, just like with the previous version, disabling pam for ly makes it unable to log in and disabling systemd for hyprland appears to do nothing.
