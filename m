From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igsc: init at 0.9.6
Date: Thu, 17 Apr 2025 05:10:23 +0000
Message-ID: <399062.rc2048242302@nixpkgs.nixlore.dev>
In-Reply-To: <399062.rc2048218217@nixpkgs.nixlore.dev>
References: <399062@nixpkgs.nixlore.dev> <399062.rc2048218217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399062#discussion_r2048242302
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metee/package.nix b/pkgs/by-name/me/metee/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "C library to access CSE/CSME/GSC firmware via a MEI interface";
> +    homepage = "https://github.com/intel/metee";
> +    license = lib.licenses.asl20;
> +    changelog = "https://github.com/intel/metee/releases/tag/${version}";

`metee` can be compiled at least on `aarch64-linux`, and should work on any platform with a PCIe slot.
