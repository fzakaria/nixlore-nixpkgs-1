From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ib-{controller,tws}: mark as broken
Date: Sun, 07 Jul 2024 13:15:00 +0000
Message-ID: <324591.rc1667691936@nixpkgs.nixlore.dev>
In-Reply-To: <324591.rc1665908182@nixpkgs.nixlore.dev>
References: <324591@nixpkgs.nixlore.dev> <324591.rc1665908182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324591#discussion_r1667691936
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ib/controller/default.nix b/pkgs/applications/office/ib/controller/default.nix
> @@ -155,6 +155,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "Automation Controller for the Trader Work Station of Interactive Brokers";
> +    broken = true;

Sounds good -- moved in a4afd7b04
