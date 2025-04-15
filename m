From: "Kiyotoko" <Kiyotoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-all-reason: init at 1.2988.0
Date: Tue, 15 Apr 2025 21:07:48 +0000
Message-ID: <398686.rc2045512512@nixpkgs.nixlore.dev>
In-Reply-To: <398686.rc2045497098@nixpkgs.nixlore.dev>
References: <398686@nixpkgs.nixlore.dev> <398686.rc2045497098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398686#discussion_r2045512512
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraPkgs = pkgs: [ openal ];
> +
> +  meta = {
> +    homepage = "https://www.beyondallreason.info/";
> +    downloadPage = "https://www.beyondallreason.info/download";

Thanks, I will add that.
