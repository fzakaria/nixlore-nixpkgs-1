From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Fri, 16 Aug 2024 06:37:31 +0000
Message-ID: <334638.rc1719412459@nixpkgs.nixlore.dev>
In-Reply-To: <334638.rc1718164915@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev> <334638.rc1718164915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#discussion_r1719412459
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

I enjoyed reading your deprecation information text. It informs the user with enough details to look into it.

Thanks again for all the work you are putting into this :)
