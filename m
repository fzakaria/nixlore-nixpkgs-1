From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: add boolToYesNo
Date: Wed, 10 Sep 2025 15:00:33 +0000
Message-ID: <413036.rc2337061196@nixpkgs.nixlore.dev>
In-Reply-To: <413036.patch.c1ad4464c6db@nixpkgs.nixlore.dev>
References: <413036@nixpkgs.nixlore.dev> <413036.patch.c1ad4464c6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413036#discussion_r2337061196
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -240,6 +240,26 @@ in
> [...]
> +    This function uses the strings "yes" and "no" to represent
> +    boolean values.
> +
> +    # Inputs
> +
> +    `b`
> +
> +    : 1\. Function argument

The boolean to convert
