From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Wed, 26 Jun 2024 18:47:12 +0000
Message-ID: <322625.rc1655368406@nixpkgs.nixlore.dev>
In-Reply-To: <322625.rc1655358508@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev> <322625.rc1655358508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#discussion_r1655368406
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5384,6 +5382,8 @@ self: super: with self; {
>  
>    hawkauthlib = callPackage ../development/python-modules/hawkauthlib { };
>  
> +  haystack-ai = callPackage ../development/python-modules/haystack-ai { };

```suggestion
  haystack-ai = callPackage ../development/python-modules/haystack-ai {
    pytorch = python3Packages.torch;
  };
```

Eval fix
