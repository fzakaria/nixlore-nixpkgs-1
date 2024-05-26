From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] testers.lycheeLinkCheck: init
Date: Sun, 26 May 2024 22:19:52 +0000
Message-ID: <298665.rc1615338210@nixpkgs.nixlore.dev>
In-Reply-To: <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev> <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665#discussion_r1615338210
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -36,6 +36,82 @@ passthru.tests.pkg-config = testers.hasPkgConfigModules {
> [...]
> +`remap` (attribe set, optional) {#tester-lycheeLinkCheck-param-remap}
> +
> +: An attribute set where the attribute names are regular expressions.
> +  The values should be strings, derivations or path values.
> +
> +  In the returned check's default configuration, external URLs are only checked when you run the `.online` attribute.
> +
> +  By adding remappings, you can check offline that URLs to external resources are correct, by providing a file system based stand-in.

```suggestion
  By adding remappings, you can check offline that URLs to external resources are correct, by providing a stand-in from the file system.
```
