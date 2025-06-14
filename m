From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add guideline to document motivation for special packaging choices
Date: Sat, 14 Jun 2025 16:32:55 +0000
Message-ID: <416728.rc2147020203@nixpkgs.nixlore.dev>
In-Reply-To: <416728.patch.0930b566b81e@nixpkgs.nixlore.dev>
References: <416728@nixpkgs.nixlore.dev> <416728.patch.0930b566b81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416728#discussion_r2147020203
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -946,6 +946,11 @@ Reviewing process:
>  - Verify any change of upstream.
>    - If switching from e.g. PyPi to GitHub, verify that the repo is the official one.
>    - If switching to a fork, check with external sources like other package repositories for community consensus.
> +- Ensure any special packaging choices and required context are documented in i.e. a the name of the patch or in a comment.

I think the `a` is still one to many. Must have overlooked it in my diff.

```suggestion
- Ensure any special packaging choices and required context are documented in i.e. the name of the patch or in a comment.
```
