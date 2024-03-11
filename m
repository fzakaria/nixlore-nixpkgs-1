From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-rc.16 backports
Date: Mon, 11 Mar 2024 15:23:35 +0000
Message-ID: <294824.rc1519908658@nixpkgs.nixlore.dev>
In-Reply-To: <294824.rc1519872543@nixpkgs.nixlore.dev>
References: <294824@nixpkgs.nixlore.dev> <294824.rc1519872543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294824#discussion_r1519908658
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -24,8 +24,8 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {

It is weird to call it unstable since it comes from the backports branch for version 1.1.0-rc.16 of kanidm, not the master one. Previous commits on kanidm didn't specified this suffix (https://github.com/NixOS/nixpkgs/pull/264658/commits/650e5169319788e2a06468585c59aaf1a355166f). May be it is better to put something like `rev-2024-02-28`
