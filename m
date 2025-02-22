From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pen: init at 0.34.1
Date: Sat, 22 Feb 2025 23:36:29 +0000
Message-ID: <383640.rc1966625343@nixpkgs.nixlore.dev>
In-Reply-To: <383640.rc1966624841@nixpkgs.nixlore.dev>
References: <383640@nixpkgs.nixlore.dev> <383640.rc1966624841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383640#discussion_r1966625343
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pen/package.nix b/pkgs/by-name/pe/pen/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pen";
> +  version = "0.34.1";
> +
> +  src = fetchzip {
> +    url = "https://siag.nu/pub/pen/pen-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-dBxqjLeRNhPgftZ3IYBh97FwkdX3Bp0Iu37HGTuYhYY=";
> +  };

i have no idea whats going on here but the file served from the url right now matches the one i got when i initially packaged it 
![image](https://github.com/user-attachments/assets/170476ac-46a1-405b-9ae7-7de7d1b8f770)
