From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Thu, 25 Jul 2024 22:52:00 +0000
Message-ID: <315411.rc1692239896@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1692202381@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1692202381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1692239896
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -157,6 +157,70 @@ rec {
> [...]
> +  trimWith =
> +    {
> +      # Trim leading whitespace
> +      start ? false,
> +      # Trim trailing whitespace
> +      end ? false,
> +      # Forward compatibility
> +      ...

Interesting example!

The only concrete example _I_ can think of is outside of `lib` anyway, so probably not relevant: https://github.com/NixOS/nixpkgs/blob/72b5f58e5bba538ca62c10cd1ab5a4baef03402a/pkgs/applications/editors/neovim/utils.nix#L41-L42

and

https://github.com/NixOS/nixpkgs/blob/b7aed13df5ea800264d72cb76b9db5031afc322f/pkgs/applications/editors/neovim/wrapper.nix#L46

Either way, I've removed the ellipses, thanks for the feedback!
