From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sat, 03 May 2025 11:24:40 +0000
Message-ID: <403862.rc2072376372@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072365114@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072365114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072376372
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      ping-pong-shared = callPackage ./tests/ping-pong-shared { };
> +    };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Stiffstream/sobjectizer/tree/master";
> +    changelog = "https://github.com/Stiffstream/sobjectizer/releases/tag/v.${finalAttrs.version}";
> +    description = "An implementation of Actor, Publish-Subscribe, and CSP models in one rather small C++ framework. With performance, quality, and stability proved by years in the production. ";

Can you explain why I should remove this:
```With performance, quality, and stability proved by years in the production. ```?

IMHO, this is an important fact.
