From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate examples in testers chapter to admonitions
Date: Thu, 21 Dec 2023 11:53:08 +0000
Message-ID: <275791.rc1433971089@nixpkgs.nixlore.dev>
In-Reply-To: <275791.patch.aa224aae5795@nixpkgs.nixlore.dev>
References: <275791@nixpkgs.nixlore.dev> <275791.patch.aa224aae5795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275791#discussion_r1433971089
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -83,7 +91,18 @@ This returns a derivation with an override on the builder, with the following ef
>   - Move `$out` to `$out/result`, if it exists (assuming `out` is the default output)
>   - Save the build log to `$out/testBuildFailure.log` (same)
>  
> -Example:
> +While `testBuildFailure` is designed to keep changes to the original builder's environment to a minimum, some small changes are inevitable.

```suggestion
While `testBuildFailure` is designed to keep changes to the original builder's environment to a minimum, some small changes are inevitable:
```
