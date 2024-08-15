From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Thu, 15 Aug 2024 09:07:55 +0000
Message-ID: <334638.rc1718164915@nixpkgs.nixlore.dev>
In-Reply-To: <334638.patch.e4767b472758@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev> <334638.patch.e4767b472758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#discussion_r1718164915
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
> @@ -27,5 +27,8 @@ stdenv.mkDerivation rec {
>      homepage = "https://gitlab.matrix.org/matrix-org/olm";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ tilpner oxzi ];
> +    knownVulnerabilities = [
> +      "libolm is deprecated upstream with an AES cache timing vulnerability that upstream doesn't plan to fix"

Could you please add more details, for example, linking the olm commit stating it as deprecated - https://gitlab.matrix.org/matrix-org/olm/-/commit/6d4b5b07887821a95b144091c8497d09d377f985 - and Soatok's blog post.
