From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] testers.lycheeLinkCheck: init
Date: Sun, 26 May 2024 14:25:46 +0000
Message-ID: <298665.rc1615214202@nixpkgs.nixlore.dev>
In-Reply-To: <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev> <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665#discussion_r1615214202
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -36,6 +36,61 @@ passthru.tests.pkg-config = testers.hasPkgConfigModules {
> [...]
> +
> +:::
> +
> +### Return value {#tester-lycheeLinkCheck-return}
> +
> +This tester produces a package that does not produce useful outputs, but only succeeds if the hyperlinks in your site are correct. The build log will list the broken links.
> +
> +You may use it in two modes:

```suggestion
It has two modes:
```
