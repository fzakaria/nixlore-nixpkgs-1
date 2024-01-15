From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update content on dockerTools.buildImage and follow doc conventions
Date: Mon, 15 Jan 2024 23:18:32 +0000
Message-ID: <278956.rc1452795212@nixpkgs.nixlore.dev>
In-Reply-To: <278956.rc1449076076@nixpkgs.nixlore.dev>
References: <278956@nixpkgs.nixlore.dev> <278956.rc1449076076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278956#discussion_r1452795212
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -36,84 +48,216 @@ buildImage {
> [...]
> +  This attribute is ignored if `runAsRoot` is `null`.
> +
> +    _Default value:_ 512.
> +
> +`created` _optional_
> +
> +: Specifies the time of creation of the generated image.
> +  This should be either an ISO-8601-formatted date and time or `"now"`, in which case `buildImage` will use the current date.

```suggestion
  This should be either a date and time formatted according to [ISO-8601](https://en.wikipedia.org/wiki/ISO_8601)  or `"now"`, in which case `buildImage` will use the current date.
```
