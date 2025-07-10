From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] procfd: init at 1.1.0
Date: Thu, 10 Jul 2025 04:33:22 +0000
Message-ID: <423769.rc2196524207@nixpkgs.nixlore.dev>
In-Reply-To: <423769.rc2195613077@nixpkgs.nixlore.dev>
References: <423769@nixpkgs.nixlore.dev> <423769.rc2195613077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423769#discussion_r2196524207
X-GitHub-Login: DESPsyched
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

Fair enough
