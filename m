From: "jramrath" <jramrath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Difference between ventoy & ventoy-full
Date: Sun, 21 Jan 2024 18:29:16 +0000
Message-ID: <282029.c1902720897@nixpkgs.nixlore.dev>
In-Reply-To: <282029@nixpkgs.nixlore.dev>
References: <282029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282029#issuecomment-1902720897
X-GitHub-Login: jramrath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both packages' "Source" link to the same [`default.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/tools/cd-dvd/ventoy/default.nix#L190) file. 

The only difference I can find is in [`all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix): 
![image](https://github.com/NixOS/nixpkgs/assets/35172494/eeb5088a-4b4c-4631-80bc-fd8505db516f)

If I didn't miss anything, `ventoy-full` also installs some optional dependencies.
Not sure what effect that has on Ventoy though.
