From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] procfd: init at 1.1.0
Date: Wed, 09 Jul 2025 17:36:16 +0000
Message-ID: <423769.rc2195613077@nixpkgs.nixlore.dev>
In-Reply-To: <423769.patch.2d3594f389f9@nixpkgs.nixlore.dev>
References: <423769@nixpkgs.nixlore.dev> <423769.patch.2d3594f389f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423769#discussion_r2195613077
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/procfd/package.nix b/pkgs/by-name/pr/procfd/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  cargoHash = "sha256-c0fIv1yyOwgUsdiQuKPWE4ZKLsaZRwosjswV+++bjT8=";
> +
> +  meta = {
> +    description = "Linux lsof replacement to list open file descriptors for processes";
> +    homepage = "https://github.com/deshaw/procfd";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "procfd";
> +    platforms = lib.platforms.unix;

The upstream claims it only supports Linux. Did you test it on a \*BSD machine by any chance? If not, better set `platforms.linux` instead
