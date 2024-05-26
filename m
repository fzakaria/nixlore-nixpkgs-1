From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] testers.lycheeLinkCheck: init
Date: Sun, 26 May 2024 22:19:23 +0000
Message-ID: <298665.rc1615338115@nixpkgs.nixlore.dev>
In-Reply-To: <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev> <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665#discussion_r1615338115
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -36,6 +36,82 @@ passthru.tests.pkg-config = testers.hasPkgConfigModules {
> [...]
> +`site` (path or derivation) {#tester-lycheeLinkCheck-param-site}
> +
> +: The path to the files to check.
> +
> +`remap` (attribe set, optional) {#tester-lycheeLinkCheck-param-remap}
> +
> +: An attribute set where the attribute names are regular expressions.
> +  The values should be strings, derivations or path values.

```suggestion
  The values should be strings, derivations, or path values.
```

We seem to have converged on the Oxford comma. (Maybe I should write that into the guidelines...)
