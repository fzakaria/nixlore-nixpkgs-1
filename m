From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: 2.15.0 -> 2.16.0
Date: Wed, 15 Jan 2025 14:15:13 +0000
Message-ID: <373763.rc1916722100@nixpkgs.nixlore.dev>
In-Reply-To: <373763.rc1916693204@nixpkgs.nixlore.dev>
References: <373763@nixpkgs.nixlore.dev> <373763.rc1916693204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373763#discussion_r1916722100
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cruft/package.nix b/pkgs/by-name/cr/cruft/package.nix
> @@ -1,34 +1,35 @@
> [...]
>  
>    build-system = with python3Packages; [
> -    poetry-core
> +    hatchling
>    ];
>  
>    nativeCheckInputs = with python3Packages; [
>      pytest7CheckHook

No, upstream uses `pytest.raises(None)` and passing None is deprecated, it raises an error in v8
