From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Fri, 11 Oct 2024 06:00:34 +0000
Message-ID: <347648.rc1796460729@nixpkgs.nixlore.dev>
In-Reply-To: <347648.rc1796203269@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev> <347648.rc1796203269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648#discussion_r1796460729
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram/default.nix b/pkgs/applications/science/math/wolfram/default.nix
> @@ -59,13 +59,22 @@ let versions = callPackage ./versions.nix { };
>  in
>  
>  callPackage ./generic.nix {
> +

These empty lines act as visual helpers to increase the readability of the code. If the definitions are more than a few and some of them are longer than one line, I find the code with empty lines easier to read because the brain does not need to track the boundaries of the members, reducing the mental burden subconsciously. Compare the two snippets below:

![image](https://github.com/user-attachments/assets/dd56e494-78d5-48c9-bd22-f6c451b7fb23)

vesus

![image](https://github.com/user-attachments/assets/3ef76e0b-284e-42a1-a1c4-ccb9c2d695d9)

The one on the top seems too dense. This is a personal taste, of course.
