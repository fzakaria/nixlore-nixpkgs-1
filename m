From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-land: Rewrite and migrate from elmPackages to pkgs/by-name
Date: Sat, 15 Feb 2025 19:12:23 +0000
Message-ID: <382369.rc1957176553@nixpkgs.nixlore.dev>
In-Reply-To: <382369.rc1957176077@nixpkgs.nixlore.dev>
References: <382369@nixpkgs.nixlore.dev> <382369.rc1957176077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382369#discussion_r1957176553
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elm-land/package.nix b/pkgs/by-name/el/elm-land/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +, fetchFromGitHub
> +, elmPackages
> +, versionCheckHook
> +, writeShellScript
> +, nix-update
> +, elm2nix
> +, nixfmt-rfc-style
> +}:

I think it's failing https://github.com/NixOS/nixpkgs/actions/runs/13347842065/job/37280534110?pr=382369 because of this formatting.

My understanding is that it likes:

```nix
{
  foo,
  bar,
  baz,
}:
```

style but I'm yet to try it myself.
