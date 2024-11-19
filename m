From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2411: add highlight for the Darwin changes
Date: Tue, 19 Nov 2024 12:34:11 +0000
Message-ID: <356689.rc1848279765@nixpkgs.nixlore.dev>
In-Reply-To: <356689.patch.5113c488afae@nixpkgs.nixlore.dev>
References: <356689@nixpkgs.nixlore.dev> <356689.patch.5113c488afae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356689#discussion_r1848279765
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -18,6 +13,16 @@
>      [2.24](https://nix.dev/manual/nix/latest/release-notes/rl-2.24).
>    Notable changes include improvements to Git fetching, documentation comment support in `nix-repl> :doc`, as well as many quality of life additions.
>  
> +- There have been significant changes and improvements to macOS support.

```suggestion
- There have been significant changes to macOS support.
```

Not sure this part makes sense here as only one of these points is an improvement
