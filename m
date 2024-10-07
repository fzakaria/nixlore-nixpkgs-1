From: "saghirb" <saghirb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra likely due to pkg-config on Darwin
Date: Mon, 07 Oct 2024 08:40:27 +0000
Message-ID: <346425.c2396285932@nixpkgs.nixlore.dev>
In-Reply-To: <346425@nixpkgs.nixlore.dev>
References: <346425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346425#issuecomment-2396285932
X-GitHub-Login: saghirb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> ### Metadata
> I can't run the below, because as explained above, I don't have the hardware.
> 
> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
> 
> ```
> [user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
> output here
> ```
> 
> Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

```
% nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/i17n43d9h64nzp5mjwd8zlj00i1zpab0-DarwinTools-1
  /nix/store/g16nnzwy639cmbhcggrwniba70fympah-nix-info
copying path '/nix/store/i17n43d9h64nzp5mjwd8zlj00i1zpab0-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/g16nnzwy639cmbhcggrwniba70fympah-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
