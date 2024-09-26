From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] JDK updates and removals
Date: Thu, 26 Sep 2024 10:03:40 +0000
Message-ID: <344544.rc1776765010@nixpkgs.nixlore.dev>
In-Reply-To: <344544.rc1776304277@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev> <344544.rc1776304277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544#discussion_r1776765010
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1163,8 +1163,13 @@ mapAliases {
>    openjdk20_headless = openjdk20; # Added 2024-08-01
>    jdk20 = openjdk20; # Added 2024-08-01
>    jdk20_headless = openjdk20; # Added 2024-08-01
> +  openjdk22 = throw "OpenJDK 22 was removed as it has reached its end of life"; # Added 2024-09-24
> +  openjdk22_headless = openjdk20; # Added 2024-09-24

Whoops; fixed.
