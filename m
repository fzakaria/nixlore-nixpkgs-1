From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add hotlinks to package and module reviewing guides, minor touchups
Date: Mon, 13 Nov 2023 12:46:09 +0000
Message-ID: <263575.rc1391071086@nixpkgs.nixlore.dev>
In-Reply-To: <263575.rc1390566527@nixpkgs.nixlore.dev>
References: <263575@nixpkgs.nixlore.dev> <263575.rc1390566527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263575#discussion_r1391071086
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -310,6 +310,7 @@ A (typically large) program with a distinct user interface, primarily used inter
>  # Conventions
>  
>  ## Package naming
> +[package-naming]: #package-naming

dropping the ones i added in this PR. We can prune the ones that already exist once an xrefcheck is in place
