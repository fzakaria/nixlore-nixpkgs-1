From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Thu, 08 May 2025 11:06:06 +0000
Message-ID: <405187.rc2079502298@nixpkgs.nixlore.dev>
In-Reply-To: <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2079502298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,28 @@ Before adding a new package, please consider the following questions:
> [...]
>  
>  If any of these questions' answer is no, then you should probably not add the package.
>  
> +Special care has to be taken with security-critical software components.
> +* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs
> +* Any package depending on a known-vulnerable library should be considered carefully.
> +* Packages typically used with untrusted data should have a maintained and responsible upstream. For example:
> +  * Web engines like chromium and gecko receive frequent updates. Any package which does not keep up-to-date web engines should be considered vulnerable.

```suggestion
  * Web engines like Chromium or Gecko receive frequent updates. Any package which does not keep up-to-date web engines should be considered vulnerable.
```
