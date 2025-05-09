From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add instructions to load development utilities
Date: Fri, 09 May 2025 21:21:38 +0000
Message-ID: <405658.rc2082516147@nixpkgs.nixlore.dev>
In-Reply-To: <405658.patch.6d76a4ff8551@nixpkgs.nixlore.dev>
References: <405658@nixpkgs.nixlore.dev> <405658.patch.6d76a4ff8551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405658#discussion_r2082516147
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -34,6 +34,45 @@ $ nix-build doc
>  
>  If the build succeeds, the manual will be in `./result/share/doc/nixpkgs/manual.html`.
>  
> +### Shell utilities

```suggestion
### Development environment
```

This really has nothing to do with shells or any particular shell. I agree it's about utilities, but it would probably not be idiomatic to say "development utilities" or "contribution utilities"...
