From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roave-backward-compatibility-check: init at 8.8.0
Date: Thu, 23 May 2024 08:52:10 +0000
Message-ID: <313907.rc1611284214@nixpkgs.nixlore.dev>
In-Reply-To: <313907.rc1611280963@nixpkgs.nixlore.dev>
References: <313907@nixpkgs.nixlore.dev> <313907.rc1611280963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313907#discussion_r1611284214
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roave-backward-compatibility-check/package.nix b/pkgs/by-name/ro/roave-backward-compatibility-check/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      package = roave-backward-compatibility-check;
> +      version = finalAttrs.version;
> +    };
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/Roave/BackwardCompatibilityCheck/releases/tag/${finalAttrs.version}";
> +    description = "A tool to compare two revisions of a class API to check for BC breaks";

Thanks! Fixed.
