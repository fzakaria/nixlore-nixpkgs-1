From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.7
Date: Mon, 11 Nov 2024 03:22:56 +0000
Message-ID: <339370.c2467155637@nixpkgs.nixlore.dev>
In-Reply-To: <339370@nixpkgs.nixlore.dev>
References: <339370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339370#issuecomment-2467155637
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails:
> 
> ```
> building '/nix/store/h27blkagnak2sabmhipwx7kxn5jrlf9y-beatsabermodmanager-0.0.6.drv'...
> Running phase: unpackPhase
> unpacking source archive /nix/store/snvc6h0lg7vf7ks0d66zgfpnjf1sknx6-source
> source root is source
> Running phase: patchPhase
> Running phase: configureNuget
> error: File '/build/source/nuget.config' does not exist.
> ```

Same here, just tried it by overlaying it into my flake and got the same result
```
beatsabermodmanager> building '/nix/store/jhnhvdqxf6128lwyvpa0a6c82sm5mamc-beatsabermodmanager-0.0.6.drv'
beatsabermodmanager> Running phase: unpackPhase
beatsabermodmanager> unpacking source archive /nix/store/snvc6h0lg7vf7ks0d66zgfpnjf1sknx6-source
beatsabermodmanager> source root is source
beatsabermodmanager> Running phase: patchPhase
beatsabermodmanager> Running phase: configureNuget
beatsabermodmanager> error: File '/build/source/nuget.config' does not exist.
```
