From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 04:04:58 +0000
Message-ID: <326406.rc1675231463@nixpkgs.nixlore.dev>
In-Reply-To: <326406.patch.1542e50e600e@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev> <326406.patch.1542e50e600e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#discussion_r1675231463
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-12.3/frameworks/fixups.nix b/pkgs/os-specific/darwin/apple-sdk-12.3/frameworks/fixups.nix
> @@ -0,0 +1,160 @@
> [...]
> +      libobjc = objc4;
> +    in
> +    with frameworks;
> +    {
> +      # Below this comment are entries migrated from before the generator was
> +      # added. If, for a given framework, you are able to reverify the extra
> +      # deps are really necessary on top of the generator deps, move it above
> +      # this comment (and maybe document your findings).

seems unfortunate that these are not verified -- tho the top comment seems to say they are as it notes trial / error.
