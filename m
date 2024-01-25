From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update manuals bespoke syntax
Date: Thu, 25 Jan 2024 15:23:19 +0000
Message-ID: <264450.rc1466536084@nixpkgs.nixlore.dev>
In-Reply-To: <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
References: <264450@nixpkgs.nixlore.dev> <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264450#discussion_r1466536084
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -114,3 +119,74 @@ pear
> [...]
> +    { a = 1; b = 2;}
> +    ```
> +
> +and after code fencing
> +:::
> +```
> +
> +Defining examples through the `example` fencing class adds them to a "List of Examples" section after the Table of Contents.

```suggestion
Defining examples through the `example` fencing class adds them to a "List of Examples" section after the Table of Contents.
Though this is not shown in the rendered documentation on nixos.org.
```
