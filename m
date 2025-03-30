From: "gunbux" <gunbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: add optional dependencies for help and browser support
Date: Sun, 30 Mar 2025 14:05:49 +0000
Message-ID: <393339.rc2020167701@nixpkgs.nixlore.dev>
In-Reply-To: <393339.rc2018403890@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev> <393339.rc2018403890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339#discussion_r2020167701
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -1,9 +1,18 @@
>  {
>    python3Packages,
>    withPlaywright ? false,
> +  withBrowser ? false,
> +  withHelp ? false,
> +  withOptional ? false,

You're right on this, and I was kind of confused why I didn't catch this when testing. I'm not really sure how pkgs/by-name/ai/aider works, so I could be wrong but it doesn't seem like this file is written as intended
