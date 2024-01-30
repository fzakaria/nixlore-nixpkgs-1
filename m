From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Tue, 30 Jan 2024 06:10:33 +0000
Message-ID: <284812.rc1470637622@nixpkgs.nixlore.dev>
In-Reply-To: <284812.rc1470097391@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.rc1470097391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1470637622
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,47 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.programs.nist-feed;
> +in
> +{
> +  options = {
> +    programs.nist-feed = {

I think it would be better to classify it as a program, rather than a service. The boundary is confusing though 😕
