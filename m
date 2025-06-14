From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add guideline to document motivation for special packaging choices
Date: Sat, 14 Jun 2025 16:23:36 +0000
Message-ID: <416728.rc2147016165@nixpkgs.nixlore.dev>
In-Reply-To: <416728.patch.0930b566b81e@nixpkgs.nixlore.dev>
References: <416728@nixpkgs.nixlore.dev> <416728.patch.0930b566b81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416728#discussion_r2147016165
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -977,6 +982,7 @@ Sample template for a package update review is provided below.
>  - [ ] package builds on ARCHITECTURE
>  - [ ] executables tested on ARCHITECTURE
>  - [ ] any change of upstream are verified
> +- [ ] the motivation for any special packaging choices are documented

Either:

```suggestion
- [ ] the motivation for any special packaging choices is documented
```

Or:

```suggestion
- [ ] the motives for any special packaging choices are documented
```
