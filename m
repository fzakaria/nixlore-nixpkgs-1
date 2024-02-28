From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.11] stdenv: substituteStream: deprecate --replace in favor of --replace-{fail,warn,quiet}
Date: Wed, 28 Feb 2024 22:56:25 +0000
Message-ID: <292069.rc1506774235@nixpkgs.nixlore.dev>
In-Reply-To: <292069.r1907608939@nixpkgs.nixlore.dev>
References: <292069@nixpkgs.nixlore.dev> <292069.r1907608939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292069#discussion_r1506774235
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -1299,6 +1299,10 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
>    The configuration file could previously be read, when `userControlled.enable` (non-default),
>    by users who are in both `wheel` and `userControlled.group` (defaults to `wheel`)
>  
> +- `stdenv`: The `--replace` flag in `substitute`, `substituteInPlace`, `substituteAll`,
> +  `substituteAllStream`, and `substituteStream` is now deprecated if favor of
> +  the new `--replace-fail`, `--replace-warn` and `--replace-quiet`.
> +  The deprecated `--replace` equates to `--replace-warn`.

These release notes won't be published, that only happened when 23.11 is released.
