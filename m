From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNextcloudApp: use fetchurl by default
Date: Mon, 05 Aug 2024 10:51:26 +0000
Message-ID: <332226.rc1703930053@nixpkgs.nixlore.dev>
In-Reply-To: <332226.patch.da8b0f0621ed@nixpkgs.nixlore.dev>
References: <332226@nixpkgs.nixlore.dev> <332226.patch.da8b0f0621ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332226#discussion_r1703930053
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -175,6 +175,10 @@
>    and `nodePackages.vscode-json-languageserver-bin` were dropped due to an unmaintained upstream.
>    The `vscode-langservers-extracted` package is a maintained drop-in replacement.
>  
> +- `fetchNextcloudApp` has been rewritten to use `fetchurl` rather than
> +  `fetchpatch`. This invalidates all existing hashes but you can restore the

I think you mean `fetchzip` here?
