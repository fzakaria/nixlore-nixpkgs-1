From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Mon, 29 Apr 2024 20:59:22 +0000
Message-ID: <305348.rc1583760326@nixpkgs.nixlore.dev>
In-Reply-To: <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1583760326
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise/default.nix b/pkgs/development/libraries/rnnoise/default.nix
> @@ -24,6 +24,14 @@ in stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-Qaf+0iOprq7ILRWNRkBjsniByctRa/lFVqiU5ZInF/Q=";
>    };
>  
> +  patches = [
> +    # remove when updating
> +    (fetchpatch {
> +      url = "https://github.com/xiph/rnnoise/commit/372f7b4b76cde4ca1ec4605353dd17898a99de38.patch";
> +      sha256 = "sha256-Dzikb59hjVxd1XIEj/Je4evxtGORkaNcqE+zxOJMSvs=";

```suggestion
      hash = "sha256-Dzikb59hjVxd1XIEj/Je4evxtGORkaNcqE+zxOJMSvs=";
```
