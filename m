From: "alexeyabel" <alexeyabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs#kmail fails to launch -- The Email program encountered a fatal error and will terminate now. The error was: Unable to obtain agent type ''.
Date: Sun, 31 Mar 2024 13:43:37 +0000
Message-ID: <266565.c2028748197@nixpkgs.nixlore.dev>
In-Reply-To: <266565@nixpkgs.nixlore.dev>
References: <266565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266565#issuecomment-2028748197
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem still occurs in NixOS 23.11

After running `nix-shell -p kmail` and then `kmail` a KMail error dialogue states

```
The Email program encountered a fatal error and will terminate now.
The error was:
Unable to obtain agent type ''.
```

Screenshot:
![Screenshot_20240331_153904-1](https://github.com/NixOS/nixpkgs/assets/17473656/36dc0b68-ae03-4c1e-ad06-4dbdb245b613)

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5648.44733514b72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"agenix, home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
