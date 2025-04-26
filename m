From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl2505: mention addition of `goSum` to `buildGoModule`
Date: Sat, 26 Apr 2025 15:22:43 +0000
Message-ID: <401225.rc2061400210@nixpkgs.nixlore.dev>
In-Reply-To: <401225.patch.5761f0acc7c6@nixpkgs.nixlore.dev>
References: <401225@nixpkgs.nixlore.dev> <401225.patch.5761f0acc7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401225#discussion_r2061400210
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -188,6 +188,13 @@ Whether the build result should be allowed to contain references to the Go tool
>  
>  Defaults to `false`
>  
> +### `goSum` {#var-go-goSum}
> +
> +Specifies the contents of the `go.sum` file and triggers rebuilds when it changes. This helps combat inconsistent dependency errors on go.sum changes.

```suggestion
Specifies the contents of the `go.sum` file and triggers rebuilds when it changes. This helps combat inconsistent dependency errors on `go.sum` changes.
```
