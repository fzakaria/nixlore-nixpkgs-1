From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 22:47:11 +0000
Message-ID: <383214.rc1985811352@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.731b74db8b1e@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.731b74db8b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985811352
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -347,6 +347,97 @@ testers.testEqualContents {
> [...]
> +  expectedArray = [
> +    "cowbell"
> +    "cowbell"
> +    "cowbell"
> +  ];
> +  script = ''
> +    addCowbell() {
> +      local -rn arrayNameRef="$1"

-r is readonly
-n is nameref
