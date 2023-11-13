From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add hotlinks to package and module reviewing guides, minor touchups
Date: Mon, 13 Nov 2023 02:23:24 +0000
Message-ID: <263575.rc1390566527@nixpkgs.nixlore.dev>
In-Reply-To: <263575.patch.8feb68f9653d@nixpkgs.nixlore.dev>
References: <263575@nixpkgs.nixlore.dev> <263575.patch.8feb68f9653d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263575#discussion_r1390566527
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -310,6 +310,7 @@ A (typically large) program with a distinct user interface, primarily used inter
>  # Conventions
>  
>  ## Package naming
> +[package-naming]: #package-naming

I'm tending towards not having these, because otherwise people will think that they can use `#<left hand sid>` in URLs, when that's just accidental, and it would break when the header changes. So not having these doesn't give the illusion of stable anchors :)
```suggestion
```
