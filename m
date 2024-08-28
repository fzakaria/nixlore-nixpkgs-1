From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Wed, 28 Aug 2024 19:44:44 +0000
Message-ID: <337521.rc1735205434@nixpkgs.nixlore.dev>
In-Reply-To: <337521.rc1734295768@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.rc1734295768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1735205434
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -168,8 +168,6 @@
>  , "prebuild-install"
>  , "prettier"
>  , "prettier-plugin-toml"
> -, "prisma"
> -, "@prisma/language-server"

I wonder how useful it is when the version differs to the `prisma` package. And I couldn't find any references to it so it's not used by anything within nixpkgs. Though I guess it would be less controversial to keep it.
