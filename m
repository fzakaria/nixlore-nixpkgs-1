From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-oscilloscope: init at 0.17
Date: Thu, 28 Nov 2024 07:23:08 +0000
Message-ID: <322262.rc1861630437@nixpkgs.nixlore.dev>
In-Reply-To: <322262.patch.38d4b288452c@nixpkgs.nixlore.dev>
References: <322262@nixpkgs.nixlore.dev> <322262.patch.38d4b288452c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322262#discussion_r1861630437
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "iio-oscilloscope";
> +  version = "0.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "analogdevicesinc";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "iio-oscilloscope";
```
#277994
