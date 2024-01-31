From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Wed, 31 Jan 2024 09:59:27 +0000
Message-ID: <285223.rc1472580492@nixpkgs.nixlore.dev>
In-Reply-To: <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1472580492
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -902,102 +902,192 @@ The `name` argument is the name of the derivation output, which defaults to `fro
> [...]
> +
> +### Examples {#ssec-pkgs-dockerTools-helpers-examples}
> +
> +:::{.example #ex-dockerTools-helpers-buildImage}
> +# Using `dockerTools`'s environment helpers with `buildImage`
> +
> +This example adds the [`binSh`](#sssec-pkgs-dockerTools-helpers-binSh) helper to a basic Docker image built with [`dockerTools.buildImage`](#ssec-pkgs-dockerTools-buildImage).
> +Without this helper, it wouldn't be possible to enter a shell inside a container running this image.

```suggestion
Without this helper, it wouldn't be possible to enter a shell inside the container.
```

Enough context.
