From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules: Add `_prefix` module argument, improve error, add docs
Date: Fri, 09 May 2025 16:42:15 +0000
Message-ID: <398839.rc2082085604@nixpkgs.nixlore.dev>
In-Reply-To: <398839.rc2046215094@nixpkgs.nixlore.dev>
References: <398839@nixpkgs.nixlore.dev> <398839.rc2046215094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398839#discussion_r2082085604
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -115,3 +115,48 @@ A nominal type marker, always `"configuration"`.
> [...]
> +  - `_prefix`,
> +2. Attributes from the [`specialArgs`] which were passed to [`evalModules`] or `submoduleWith`. These are application-specific.
> +3. Attributes from the `_module.args` option value. These are application-specific and can be provided by any module.
> +
> +The prior two categories are available while evaluating the `imports`, whereas
> +the last category is only available after the `imports` have been resolved.
> +
> +### `lib` {#module-system-module-argument-lib}

(anchors useless) (EDIT: partially /s)

Just anchors isn't good enough because there isn't any visual indication that they exist.
I've worked around it.

This should be automated in the tooling.
