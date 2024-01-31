From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Wed, 31 Jan 2024 10:11:41 +0000
Message-ID: <285223.rc1472596253@nixpkgs.nixlore.dev>
In-Reply-To: <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1472596253
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special.md b/doc/build-helpers/special.md
> @@ -3,6 +3,7 @@
>  This chapter describes several special build helpers.
>  
>  ```{=include=} sections
> +special/fakenss.section.md

I regret that someone at some point named a whole directory so subjectively.
The only thing that's special about Nix stuff is that the outputs are [utterly boring](https://nixos.org/manual/nix/stable/store/file-system-object).
