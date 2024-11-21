From: "AxiteYT" <AxiteYT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-fhsenv-rootfs
Date: Thu, 21 Nov 2024 21:42:00 +0000
Message-ID: <357426.c2492396505@nixpkgs.nixlore.dev>
In-Reply-To: <357426@nixpkgs.nixlore.dev>
References: <357426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357426#issuecomment-2492396505
X-GitHub-Login: AxiteYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 

Build machine (I build remotely and push to a target machine):

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
 
Files:
 - repo with build contents for steam files: `https://github.com/AxiteYT/steamNixBuildFailure`
 - my nixconfig repo:  `https://github.com/AxiteYT/newnix`
