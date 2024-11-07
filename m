From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Thu, 07 Nov 2024 03:19:03 +0000
Message-ID: <353439.rc1831997133@nixpkgs.nixlore.dev>
In-Reply-To: <353439.rc1827271784@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.rc1827271784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1831997133
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -59,79 +57,59 @@ Some common issues when packaging software for Darwin:
> [...]
> -    '';
> -  }
> -  ```
> +When determining whether to use a non-default SDK, consider the following:
>  
> -  The following is a list of Xcode versions, the SDK version in nixpkgs, and the attribute to use to add it. Generally, only the last SDK release for a major version is packaged (each _x_ in 10._x_ until 10.15 is considered a major version).
> +- Try building your derivation with the default SDK. If it works, you’re done.
> +- If the package specifies a specific version, use that. See below for how to map Xcode version to SDK version.

I’m a bit confused as to the overlap between this section and the later “Picking an SDK version”, now that this gives advice about… well… picking an SDK version – perhaps they could be merged?
