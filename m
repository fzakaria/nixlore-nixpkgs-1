From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmrc-paye-tools: init at 24.1.24086.542
Date: Tue, 21 May 2024 08:38:45 +0000
Message-ID: <312536.rc1607891586@nixpkgs.nixlore.dev>
In-Reply-To: <312536.patch.318ff3ae107a@nixpkgs.nixlore.dev>
References: <312536@nixpkgs.nixlore.dev> <312536.patch.318ff3ae107a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312536#discussion_r1607891586
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmrc-paye-tools/package.nix b/pkgs/by-name/hm/hmrc-paye-tools/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +let
> +  installer = stdenv.mkDerivation rec {
> +    name = "hmrc-paye-tools-installer";
> +    version = "24.1.24086.542";
> +
> +    src = fetchurl {
> +      url = "https://www.gov.uk/government/uploads/uploaded/hmrc/payetools-rti-24.1.24086.542-linux.zip";

```suggestion
      url = "https://www.gov.uk/government/uploads/uploaded/hmrc/payetools-rti-${version}-linux.zip";
```
