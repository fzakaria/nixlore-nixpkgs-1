From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Thu, 15 Aug 2024 20:38:02 +0000
Message-ID: <334638.rc1718963938@nixpkgs.nixlore.dev>
In-Reply-To: <334638.patch.e4767b472758@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev> <334638.patch.e4767b472758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#discussion_r1718963938
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
> @@ -27,5 +27,43 @@ stdenv.mkDerivation rec {
> [...]
> +
> +      It is not known whether the vulnerabilities can be exploited over the
> +      network in practical conditions. Upstream has announced that there are
> +      no plans to fix these vulnerabilities, to move to secure cryptography
> +      implementations, or to otherwise further maintain in any capacity.
> +
> +      You should make an informed decision about whether to override
> +      this security warning, especially if you rely criticially on Matrix

```suggestion
      this security warning, especially if you rely critically on Matrix
```
