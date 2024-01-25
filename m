From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update manuals bespoke syntax
Date: Thu, 25 Jan 2024 15:23:28 +0000
Message-ID: <264450.rc1466536300@nixpkgs.nixlore.dev>
In-Reply-To: <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
References: <264450@nixpkgs.nixlore.dev> <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264450#discussion_r1466536300
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -114,3 +119,74 @@ pear
> [...]
> +```markdown
> +::: {.figure #nixos-logo}
> +# NixOS Logo
> +![NixOS logo](./nixos_logo.png)
> +:::
> +```
> +
> +Defining figures through the `figure` fencing class adds them to a `List  of Figures` after the `Table of Contents`.

```suggestion
Defining figures through the `figure` fencing class adds them to a `List  of Figures` after the `Table of Contents`.
Though this is not shown in the rendered documentation on nixos.org.
```
