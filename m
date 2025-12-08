From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: surf: fail to launch [nixos/nix-shell]
Date: Mon, 08 Dec 2025 18:36:38 +0000
Message-ID: <385315.c3628509531@nixpkgs.nixlore.dev>
In-Reply-To: <385315@nixpkgs.nixlore.dev>
References: <385315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385315#issuecomment-3628509531
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Sahityaaryan ,

X11 was being used when I opened the original ticket in February using NixOS 24.11 (Gnome on nixOS 24.11.713895.666e1b3f09c2 (Vicuna).).

Currently, the error no longer occurs. I can confirm it does not happen in these versions, also on X11:

```
[user@nixos:~]$ nixos-rebuild list-generations 
Generation  Build-date           NixOS version              Kernel   Configuration Revision  Specialisation
30 current  2025-12-08 15:27:26  25.05.813449.00d2457e2f60  6.12.60                          *
29          2025-10-17 10:21:07  25.05.811339.98ff3f9af268  6.12.53                          *
```

I haven't performed any tests with Wayland.

Given that version 25.05, whether from October or now (December), is working, I am closing the issue.
