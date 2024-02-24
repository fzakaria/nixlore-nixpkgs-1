From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-poi: init at 0.9.8
Date: Sat, 24 Feb 2024 13:20:55 +0000
Message-ID: <290766.rc1501462397@nixpkgs.nixlore.dev>
In-Reply-To: <290766.patch.a9bfb0a872e6@nixpkgs.nixlore.dev>
References: <290766@nixpkgs.nixlore.dev> <290766.patch.a9bfb0a872e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290766#discussion_r1501462397
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-poi/package.nix b/pkgs/by-name/gh/gh-poi/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/seachicken/gh-poi/releases/tag/${src.rev}";
> +    description = "GitHub CLI extension to safely clean up your local branches";
> +    homepage = "https://github.com/seachicken/gh-poi";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aspulse ];

```suggestion
    maintainers = with maintainers; [ aspulse ];
    mainProgram = "gh-poi";
```
