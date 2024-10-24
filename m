From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _1password: modernize; 2.29.0 -> 2.30.0
Date: Thu, 24 Oct 2024 14:33:40 +0000
Message-ID: <350504.rc1815128680@nixpkgs.nixlore.dev>
In-Reply-To: <350504.rc1815123595@nixpkgs.nixlore.dev>
References: <350504@nixpkgs.nixlore.dev> <350504.rc1815123595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350504#discussion_r1815128680
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_1/_1password/package.nix b/pkgs/by-name/_1/_1password/package.nix
> @@ -12,12 +23,14 @@ let
>      if extension == "zip" then fetchzip args else fetchurl args;
>  
>    pname = "1password-cli";

Would probably be less confusing. I agree its confusing to have the cli own the root name.
