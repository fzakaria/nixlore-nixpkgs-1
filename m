From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Sun, 21 Apr 2024 17:20:49 +0000
Message-ID: <301039.rc1573860855@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1564613818@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1564613818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1573860855
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -202,6 +202,12 @@ merging is handled.
>  
>  :   A string. Multiple definitions are concatenated with a colon `":"`.
>  
> +`types.hexStr`
> +
> +:   A hexadecimal value represented as string. The type only allows lowercase

Yes, I did make somewhat of a leap, and I'm sorry if my presentation was messy. I'm assuming half bytes are not ok, and I think the type should check that.

Do you have a use case where the string of hexadecimal digits does not represent bytes?
