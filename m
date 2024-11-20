From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2cdn: init at 0.1.0 and add to pkgs.formats
Date: Wed, 20 Nov 2024 13:23:56 +0000
Message-ID: <357556.rc1850311255@nixpkgs.nixlore.dev>
In-Reply-To: <357556.rc1850297511@nixpkgs.nixlore.dev>
References: <357556@nixpkgs.nixlore.dev> <357556.rc1850297511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357556#discussion_r1850311255
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2cdn/package.nix b/pkgs/by-name/js/json2cdn/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "converts a json file to dzikoysk's cdn format";
> +    homepage = "https://github.com/uku3lig/json2cdn";
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode

binarybytecode is for the mitm cache since it downloads and uses jar files, it is done the same way in the [docs](https://nixos.org/manual/nixpkgs/unstable/#gradle)
