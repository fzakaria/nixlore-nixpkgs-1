From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.29.3 -> 0.29.4
Date: Fri, 20 Sep 2024 15:20:34 +0000
Message-ID: <343270.rc1768808744@nixpkgs.nixlore.dev>
In-Reply-To: <343270.patch.9098c0ad9fc4@nixpkgs.nixlore.dev>
References: <343270@nixpkgs.nixlore.dev> <343270.patch.9098c0ad9fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343270#discussion_r1768808744
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -31,13 +31,13 @@ let
>  in
>  buildGo123Module rec {

@Saturn745 Maybe we should change it as suggested in [this comment](https://github.com/NixOS/nixpkgs/pull/341978/files/35e48f01ead0f6a68905b0b9be60ae60d94e79eb#r1768243732)? Just a friendly guess. :)
