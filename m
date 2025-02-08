From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Sat, 08 Feb 2025 13:25:26 +0000
Message-ID: <380312.rc1947808506@nixpkgs.nixlore.dev>
In-Reply-To: <380312.rc1947797741@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev> <380312.rc1947797741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#discussion_r1947808506
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Setup hook for configuring and wrapping applications based on libcosmic";
> +    maintainers = with lib.maintainers; [
> +      nyabinary
> +      thefossguy
> +    ];

More maintainers is always better!
